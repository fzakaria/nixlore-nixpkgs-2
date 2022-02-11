From: "arthurhenrique" <arthurhenrique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blocky: init
Date: Fri, 11 Feb 2022 13:13:39 +0000
Message-ID: <156763.rc804635934@nixpkgs.nixlore.dev>
In-Reply-To: <156763.patch.6532d3417ea2@nixpkgs.nixlore.dev>
References: <156763@nixpkgs.nixlore.dev> <156763.patch.6532d3417ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156763#discussion_r804635934
X-GitHub-Login: arthurhenrique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/blocky.nix b/nixos/tests/blocky.nix
> @@ -0,0 +1,54 @@
> [...]
> +      environment.systemPackages = [ pkgs.dnsutils ];
> +      services.blocky = {
> +        enable = true;
> +
> +        settings = {
> +          customDNS = {
> +            mapping = {
> +              "printer.lan" = "192.168.178.3,2001:0db8:85a3:08d3:1319:8a2e:0370:7344";

is this a hard coded address? 👀
