From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kodiPackages: add visualizations
Date: Sun, 21 May 2023 14:51:15 +0000
Message-ID: <232306.r1435551799@nixpkgs.nixlore.dev>
In-Reply-To: <232306@nixpkgs.nixlore.dev>
References: <232306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232306#pullrequestreview-1435551799
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with:
```nix
pkgs.kodi-wayland.withPackages (p: with p; [
  visualization-fishbmc
  visualization-goom
  visualization-matrix
  visualization-pictureit
  visualization-projectm
  visualization-shadertoy
  visualization-spectrum
  visualization-starburst
])
```
all visualizations works for me. Thanks a lot!

I particularly like the Matrix visualization, and the Fractal Land from shadertoy.

---

Result of `nixpkgs-review pr 232306` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
