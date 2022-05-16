From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNUcash: 4.9 -> 4.10
Date: Mon, 16 May 2022 03:49:10 +0000
Message-ID: <172445.rc873303460@nixpkgs.nixlore.dev>
In-Reply-To: <172445.rc870849817@nixpkgs.nixlore.dev>
References: <172445@nixpkgs.nixlore.dev> <172445.rc870849817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172445#discussion_r873303460
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -26,12 +26,12 @@
> [...]
> -  version = "4.9";
> +  version = "4.10";
>  
>    # raw source code doesn't work out of box; fetchFromGitHub not usable
>    src = fetchurl {
>      url = "https://github.com/Gnucash/gnucash/releases/download/${version}/${pname}-${version}.tar.bz2";
> -    hash = "sha256-mlUcMMG3EhmfwiJ6EJr7mE177xjhOBcLvHIlxsH6ty0=";
> +    hash = "sha256:0fy9p5fgi2i0x7acg5fnkfdrxxd3dypi3ykvnj53hfbfky8vpm3z";

Why?

I can't find much info about what this changes and why it's necessary/preferred/suggested:

- https://github.com/NixOS/nixpkgs/search?q=sri
- https://nixos.wiki/wiki/Nix_Hash#Usage says this is `supposedly preferred`
- https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-hash-to-sri.html says the command is experimental
