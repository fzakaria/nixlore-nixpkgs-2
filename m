From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Fri, 02 Oct 2020 19:51:09 +0000
Message-ID: <98316.c702927535@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-702927535
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you manage to make it install the configs to `$out/etc` but read them from `/etc` at runtime?

It may also need something like this to help it find various `dbus-` binaries https://github.com/pbogdan/nixpkgs/commit/2514bf231029f59cf7d96141eee4b5ea2d4812da
