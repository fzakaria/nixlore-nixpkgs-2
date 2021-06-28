From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway does not start with EGL_NOT_INITIALIZED error
Date: Mon, 28 Jun 2021 16:54:24 +0000
Message-ID: <128469.c869846650@nixpkgs.nixlore.dev>
In-Reply-To: <128469@nixpkgs.nixlore.dev>
References: <128469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128469#issuecomment-869846650
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another fix (for sway at least) is to set wayland.windowManager.sway.package to null and then enable the sway module in NixOS.

Good idea. IMO that's preferable anyway. I once suggested that in https://github.com/nix-community/home-manager/issues/1288#issuecomment-636352427 but I'm not sure if it was ever documented.

> Although form what I understand while this allows sway to work other programs depending on mesa can also break?

Yes, unfortunately (IIRC I also observed this issue with XWayland).
