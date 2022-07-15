From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runzip: enable for Darwin
Date: Fri, 15 Jul 2022 15:01:06 +0000
Message-ID: <181586.rc922252294@nixpkgs.nixlore.dev>
In-Reply-To: <181586.rc922212530@nixpkgs.nixlore.dev>
References: <181586@nixpkgs.nixlore.dev> <181586.rc922212530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181586#discussion_r922252294
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/runzip/default.nix b/pkgs/tools/archivers/runzip/default.nix
> @@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
> [...]
>    meta = {
>      description = "A tool to convert filename encoding inside a ZIP archive";
> -    license = lib.licenses.bsd2 ;
> -    maintainers = [lib.maintainers.raskin];
> -    platforms = lib.platforms.linux;
> +    license = lib.licenses.bsd2;
> +    maintainers = [ lib.maintainers.raskin ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Applied in the new commit.
