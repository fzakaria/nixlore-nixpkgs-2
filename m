From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: support wayland
Date: Tue, 06 Jul 2021 09:27:31 +0000
Message-ID: <129367.c874607663@nixpkgs.nixlore.dev>
In-Reply-To: <129367@nixpkgs.nixlore.dev>
References: <129367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129367#issuecomment-874607663
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes should not impact `glfw` or the packages that depend on it.
The hash changed because:
```
- /nix/store/imznpbb9xpqix45j2fp31z0pfbax3xzk-glfw-3.3.4.drv:{out}
+ /nix/store/988k6apczisb5yrs1kir616g70ynnkb7-glfw-3.3.4.drv:{out}
• The environments do not match:
    + postPatch=
```
