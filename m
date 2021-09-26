From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Sun, 26 Sep 2021 12:55:28 +0000
Message-ID: <118650.c927301948@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-927301948
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this issue is in plasmashell itself, i can see this via `WAYLAND_DEBUG=1`
```
[1470662.098]  -> org_kde_plasma_surface@28.set_role(1)
[1470662.128]  -> org_kde_plasma_surface@28.set_role(1)
[1470884.175]  -> org_kde_plasma_surface@28.set_role(1) -- panels
[1500945.930]  -> org_kde_plasma_surface@39.set_role(2)
[1501766.760]  -> org_kde_plasma_surface@39.set_role(2) -- desktop
```

But no other surface created by plasmashell receives role
