From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots: 0.15.0 -> 0.15.1
Date: Fri, 04 Feb 2022 20:40:38 +0000
Message-ID: <158112.r873556249@nixpkgs.nixlore.dev>
In-Reply-To: <158112@nixpkgs.nixlore.dev>
References: <158112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158112#pullrequestreview-873556249
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've manually tested it via Sway and all builds are fine now:
```
16 packages updated:
dwl fnott grimshot labwc nwg-panel python3.10-pywlroots python3.9-pywlroots qt-video-wlr qtile river rivercarro sway sway-unwrapped tinywl (0.15.0 → 0.15.1) waybar wlroots (0.15.0 → 0.15.1)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/test/.cache/nixpkgs-review/rev-1c04d6e38b24e45695e8a5da69d3543c89045d08/build.nix
16 packages built:
dwl fnott labwc nwg-panel python310Packages.pywlroots python39Packages.pywlroots qt-video-wlr qtile river rivercarro sway sway-contrib.grimshot sway-unwrapped tinywl waybar wlroots
```

I submitted the labwc fix to upstream: https://github.com/labwc/labwc/pull/228

I also updated https://github.com/NixOS/nixpkgs/issues/151311 accordingly.

Reviewed-by: primeos <primeos@users.noreply.github.com>
