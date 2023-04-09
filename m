From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: Add Wayland support; format drv
Date: Sun, 09 Apr 2023 11:22:19 +0000
Message-ID: <221180.c1501105718@nixpkgs.nixlore.dev>
In-Reply-To: <221180@nixpkgs.nixlore.dev>
References: <221180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221180#issuecomment-1501105718
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid that also the check via `swaymsg` shows xwayland for me:

```json
                {
                  "id": 146,
                  "type": "con",
                  "orientation": "none",
                  "percent": 1.0,
                  "urgent": false,
                  "marks": [
                  ],
                  "focused": false,
                  "layout": "none",
                  "border": "pixel",
                  "current_border_width": 2,
                  "rect": {
                    "x": 803,
                    "y": 80,
                    "width": 792,
                    "height": 815
                  },
                  "deco_rect": {
                    "x": 0,
                    "y": 25,
                    "width": 792,
                    "height": 25
                  },
                  "window_rect": {
                    "x": 2,
                    "y": 2,
                    "width": 788,
                    "height": 813
                  },
                  "geometry": {
                    "x": 0,
                    "y": 0,
                    "width": 1600,
                    "height": 900
                  },
                  "name": "Factorio 1.1.77",
                  "window": 20971528,
                  "nodes": [
                  ],
                  "floating_nodes": [
                  ],
                  "focus": [
                  ],
                  "fullscreen_mode": 0,
                  "sticky": false,
                  "pid": 288071,
                  "app_id": null,
                  "visible": true,
                  "max_render_time": 0,
                  "shell": "xwayland",
                  "inhibit_idle": false,
                  "idle_inhibitors": {
                    "user": "none",
                    "application": "none"
                  },
                  "window_properties": {
                    "class": ".factorio-wrapped",
                    "instance": ".factorio-wrapped",
                    "title": "Factorio 1.1.77",
                    "transient_for": null,
                    "window_type": "normal"
                  }
                },
```

Again, this is how I run it: `SDL_VIDEODRIVER=wayland  factorio`. On latest nixos-22.11, sway. Is there any other environment variable that I'm missing?
