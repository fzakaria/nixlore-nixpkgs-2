From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjfx17: init at 17.0.0.1+1
Date: Fri, 21 Jan 2022 07:24:22 +0000
Message-ID: <155746.rc789413426@nixpkgs.nixlore.dev>
In-Reply-To: <155746.patch.0db6f946fed2@nixpkgs.nixlore.dev>
References: <155746@nixpkgs.nixlore.dev> <155746.patch.0db6f946fed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155746#discussion_r789413426
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/17.nix b/pkgs/development/compilers/openjdk/openjfx/17.nix
> @@ -0,0 +1,116 @@
> [...]
> +  makePackage = args: stdenv.mkDerivation ({
> +    version = "${major}${update}${build}";
> +
> +    src = fetchFromGitHub {
> +      owner = "openjdk";
> +      repo = "jfx";
> +      rev = repover;
> +      sha256 = "sha256-PSiE9KbF/4u9VyBl9PAMLGzKyGFB86/XByeh7vhL6Kw=";

```suggestion
      hash = "sha256-PSiE9KbF/4u9VyBl9PAMLGzKyGFB86/XByeh7vhL6Kw=";
```
