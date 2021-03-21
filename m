From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
Date: Sun, 21 Mar 2021 03:31:17 +0000
Message-ID: <108672.c803506059@nixpkgs.nixlore.dev>
In-Reply-To: <108672@nixpkgs.nixlore.dev>
References: <108672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108672#issuecomment-803506059
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this same issue. It looks like gdm-wayland-session fails to start, and then it starts a gnome x session which fails because of some duplication.

https://gist.github.com/ryantm/6b07cab6e36731c5279845b09a4fe6e6 has the part of journalctl where wayland fails.
