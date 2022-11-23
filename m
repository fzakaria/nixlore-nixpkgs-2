From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: 100%CPU since glib 2.74.1
Date: Wed, 23 Nov 2022 15:47:14 +0000
Message-ID: <201324.c1325285215@nixpkgs.nixlore.dev>
In-Reply-To: <201324@nixpkgs.nixlore.dev>
References: <201324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201324#issuecomment-1325285215
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `cap_ipc_lock=ep` part is resolved by `nixos/modules/services/desktops/gnome/gnome-keyring.nix`
