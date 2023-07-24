From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moderngl-window: 2.4.2 -> 2.4.4
Date: Mon, 24 Jul 2023 20:47:27 +0000
Message-ID: <245046.rc1272739354@nixpkgs.nixlore.dev>
In-Reply-To: <245046.patch.d6a8f303ef33@nixpkgs.nixlore.dev>
References: <245046@nixpkgs.nixlore.dev> <245046.patch.d6a8f303ef33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245046#discussion_r1272739354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moderngl_window/default.nix b/pkgs/development/python-modules/moderngl_window/default.nix
> @@ -12,13 +12,13 @@
> [...]
>  buildPythonPackage rec {
>    pname = "moderngl_window";
> -  version = "2.4.2";
> +  version = "2.4.4";
>  
>    src = fetchFromGitHub {
>      owner = "moderngl";
>      repo = pname;

```suggestion
    repo = "moderngl_window";
```
