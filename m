From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] herbstluftwm 0.8.3 -> 0.9.1 + add tests
Date: Sun, 10 Jan 2021 12:45:27 +0000
Message-ID: <104920.rc554562333@nixpkgs.nixlore.dev>
In-Reply-To: <104920.patch.a6cdb113bd5f@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev> <104920.patch.a6cdb113bd5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920#discussion_r554562333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
> @@ -36,12 +38,53 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  doCheck = true;
> +
> +  checkInputs = [
> +    (python3.withPackages (ps: with ps; [ ewmh pytest xlib ]))
> +    xdotool
> +    xorg.xorgserver
> +    xorg.xsetroot

```suggestion
    xorgserver
    xsetroot
```
