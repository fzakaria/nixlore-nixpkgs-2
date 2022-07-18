From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: init at 3.11.33-jupiter-3.3-2
Date: Mon, 18 Jul 2022 14:11:25 +0000
Message-ID: <181788.c1187534883@nixpkgs.nixlore.dev>
In-Reply-To: <181788@nixpkgs.nixlore.dev>
References: <181788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181788#issuecomment-1187534883
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still waiting for my Steam Deck to arrive, but could the touch problem be related to the `--default-touch-mode` flag? I was looking at the stock `gamescope-session` and it seems to pass a lot of flags:

```
gamescope \
        --generate-drm-mode fixed \
        --xwayland-count 2 \
        -w 1280 -h 800 \
        --default-touch-mode 4 \
        --hide-cursor-delay 3000 \
        --max-scale 2 \
        --fade-out-duration 200 \
        -e -R "$socket" -T "$stats" \
        -O '*',eDP-1 \
        --cursor-hotspot 5,3 --cursor ...
```
