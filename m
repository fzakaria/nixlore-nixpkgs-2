From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2luks: 0.2.20 -> 0.2.21
Date: Wed, 12 Oct 2022 12:12:24 +0000
Message-ID: <195645.rc993376096@nixpkgs.nixlore.dev>
In-Reply-To: <195645.rc993344992@nixpkgs.nixlore.dev>
References: <195645@nixpkgs.nixlore.dev> <195645.rc993344992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195645#discussion_r993376096
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fido2luks/default.nix b/pkgs/tools/security/fido2luks/default.nix
> @@ -10,37 +10,28 @@
> [...]
> +  version = "0.2.21";
>  
>    src = fetchFromGitHub {
>      owner = "shimunn";
>      repo = pname;
>      rev = version;
> -    sha256 = "04gl7wn38f42mapmkf026rya668vvhm03yi8iqnz31xgggbr2irm";
> +    sha256 = "sha256-bXwaFiRHURvS5KtTqIj+3GlGNbEulDgMDP51ZiO1w9o=";

sha256 is still preferred as some programs like `nixpkgs-update` don't know how to handle it.
