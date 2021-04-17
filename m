From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime-music: 0.11.10 -> 0.11.11
Date: Sat, 17 Apr 2021 15:16:53 +0000
Message-ID: <119204.rc615266791@nixpkgs.nixlore.dev>
In-Reply-To: <119204.rc611627264@nixpkgs.nixlore.dev>
References: <119204@nixpkgs.nixlore.dev> <119204.rc611627264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119204#discussion_r615266791
X-GitHub-Login: SuperSandro2000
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

You can fetchpatch https://gitlab.com/sublime-music/sublime-music/-/commit/9b0af19dbdfdcc5a0fa23e73bb34c7135a8c2855.patch from https://gitlab.com/sublime-music/sublime-music/-/merge_requests/60
