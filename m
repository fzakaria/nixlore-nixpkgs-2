From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dbus-broker: 29 -> 31, use external c-util dependencies
Date: Sun, 15 May 2022 18:20:48 +0000
Message-ID: <173007.c1126990741@nixpkgs.nixlore.dev>
In-Reply-To: <173007@nixpkgs.nixlore.dev>
References: <173007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173007#issuecomment-1126990741
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I think the issue is that contrary to what is stated in the [c-stdaux source](https://github.com/c-util/c-stdaux/blob/7a8493bebc595f94ea57fa1cb6a765a66185aa95/meson.build#L22), the `cflags` variable is *not* exported and does not end up in the generated `.pc`-file.
