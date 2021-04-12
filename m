From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime-music: 0.11.10 -> 0.11.11
Date: Mon, 12 Apr 2021 16:12:14 +0000
Message-ID: <119204.rc611767627@nixpkgs.nixlore.dev>
In-Reply-To: <119204.rc611627264@nixpkgs.nixlore.dev>
References: <119204@nixpkgs.nixlore.dev> <119204.rc611627264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119204#discussion_r611767627
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -19,7 +27,7 @@ python3Packages.buildPythonApplication rec {
>  
>    nativeBuildInputs = [
>      gobject-introspection
> -    python3Packages.setuptools
> +    python3Packages.poetry

I get this error:
```
ModuleNotFoundError: No module named 'poetry.masonry'
```
when I use `poetry-core` instead of `poetry`.
