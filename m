From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: dropdown patch for wayland support
Date: Mon, 28 Dec 2020 18:22:18 +0000
Message-ID: <107818.rc549442009@nixpkgs.nixlore.dev>
In-Reply-To: <107818.patch.e128aa70f318@nixpkgs.nixlore.dev>
References: <107818@nixpkgs.nixlore.dev> <107818.patch.e128aa70f318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107818#discussion_r549442009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pavucontrol/default.nix b/pkgs/applications/audio/pavucontrol/default.nix
> @@ -10,6 +10,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1qhlkl3g8d7h72xjskii3g1l7la2cavwp69909pzmbi2jyn5pi4g";
>    };
>  
> +  patches = [
> +    # Can be removed with the next version bump

```suggestion
    # Can be removed with the 4.1 version bump
```
