From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yambar: build with dual support, both wayland and x11
Date: Fri, 19 Nov 2021 23:23:57 +0000
Message-ID: <146568.c974536484@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568#issuecomment-974536484
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone wanted to have both the X11 and wayland support, would it be sufficient to add both `yambar` and `yambar-wayland` to `environment.systemPackages`? Or would we need to add a third option `yambar-both` to `all-packages.nix`?

no but we should avoid adding unneeded packages

if someone wants both they can do add `(yambar.override { x11Support = true; waylandSupport = true; })` to their config
