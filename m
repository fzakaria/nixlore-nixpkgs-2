From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.re: 1.9.0 -> 1.10.4
Date: Mon, 17 Oct 2022 10:31:36 +0000
Message-ID: <195928.rc996892726@nixpkgs.nixlore.dev>
In-Reply-To: <195928.rc996841065@nixpkgs.nixlore.dev>
References: <195928@nixpkgs.nixlore.dev> <195928.rc996841065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195928#discussion_r996892726
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/re/default.nix b/pkgs/development/ocaml-modules/re/default.nix
> @@ -1,16 +1,29 @@
> [...]
> +
>  buildDunePackage rec {
>    pname = "re";
> -  version = "1.9.0";
> +  version = version_sha.version;
>  
> -  minimumOCamlVersion = "4.02";
> +  minimalOCamlVersion = "4.02";

Sorry, I confused the two about which one we are supposed to use
