From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 14 Dec 2022 15:10:01 +0000
Message-ID: <192285.rc1048591419@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc1045148009@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc1045148009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1048591419
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/akkoma.nix b/nixos/tests/akkoma.nix
> @@ -0,0 +1,120 @@
> [...]
> +in
> +{
> +  name = "akkoma";
> +  nodes = {
> +    client = { nodes, pkgs, config, ... }: {
> +      security.pki.certificateFiles = [ "${tlsCert}/cert.pem" ];
> +      networking.extraHosts = hosts nodes;
> +      environment.systemPackages = with pkgs; [ toot sendToot checkFe ];

I’ll change it as requested.
