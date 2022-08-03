From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: follow profile updates when searching apps
Date: Wed, 03 Aug 2022 04:55:06 +0000
Message-ID: <118100.c1203483569@nixpkgs.nixlore.dev>
In-Reply-To: <118100@nixpkgs.nixlore.dev>
References: <118100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118100#issuecomment-1203483569
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe the solution is to check here if the directory it wants to watch is a symlink to /nix, and if so, pass `FALSE` instead of `TRUE`?

https://github.com/frida/glib/blob/ceb3ada29104dc85dbb116e7dca32ba565aad368/gio/gdesktopappinfo.c#L1433
