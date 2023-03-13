From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gamescope: 3.11.49 -> 3.11.52-beta6
Date: Mon, 13 Mar 2023 15:21:32 +0000
Message-ID: <219548.rc1134155387@nixpkgs.nixlore.dev>
In-Reply-To: <219548.patch.00398e923cef@nixpkgs.nixlore.dev>
References: <219548@nixpkgs.nixlore.dev> <219548.patch.00398e923cef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219548#discussion_r1134155387
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/gamescope/default.nix b/pkgs/applications/window-managers/gamescope/default.nix
> @@ -18,15 +19,25 @@
>  , seatd
>  , xwayland
>  , glslang
> +, hwdata
> +, openvr
>  , stb
> -, wlroots
> +, wlroots_0_16

```suggestion
, wlroots_0_16
```
Pinned version is usually inherited from top-level.
