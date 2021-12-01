From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: 0.10.0 -> 0.10.3
Date: Wed, 01 Dec 2021 13:07:27 +0000
Message-ID: <144026.c983623320@nixpkgs.nixlore.dev>
In-Reply-To: <144026@nixpkgs.nixlore.dev>
References: <144026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144026#issuecomment-983623320
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I made this, v0.10.4 was released. Unfortunately, it doesn't work for me due to some weird latte-containment issues.

```
file:///nix/store/w75m02n2ggx6m2iz0rvmwcngr6d8y5r8-latte-dock-0.10.4/share/plasma/plasmoids/org.kde.latte.containment/contents/ui/main.qml:980:5: Type Ability.Indicators unavailable

file:///nix/store/w75m02n2ggx6m2iz0rvmwcngr6d8y5r8-latte-dock-0.10.4/share/plasma/plasmoids/org.kde.latte.containment/contents/ui/abilities/Indicators.qml:97:9: Cannot assign to non-existent property "backgroundCornerMargin"
```
