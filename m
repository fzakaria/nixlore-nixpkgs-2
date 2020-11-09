From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Mon, 09 Nov 2020 15:55:31 +0000
Message-ID: <103138.rc519920118@nixpkgs.nixlore.dev>
In-Reply-To: <103138.rc519479459@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.rc519479459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r519920118
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
> @@ -0,0 +1,270 @@
> [...]
> +    ${nodes.client.config.networking.primaryIPAddress} client.nixos.test
> +  '';
> +in import ./make-test-python.nix {
> +  name = "pleroma";
> +  nodes = {
> +    client = { nodes, pkgs, config, ... }: {
> +      security.pki.certificateFiles = [ "${tls-cert pkgs}/cert.pem" ];
> +      console.keyMap = "fr-bepo";

French soft power :P 

(fixed).
