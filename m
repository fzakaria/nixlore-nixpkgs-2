From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix datadir location
Date: Sun, 25 Jul 2021 11:35:05 +0000
Message-ID: <131279.c886188435@nixpkgs.nixlore.dev>
In-Reply-To: <131279@nixpkgs.nixlore.dev>
References: <131279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131279#issuecomment-886188435
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix and sorry for my delayed response (it was an unfortunate timing for me).
The diff LGTM and my substitutions in #89657 do indeed look wrong (I wonder how that happened because apparently I've tested it: "I tested this with Mesa 2.1.5 and used strace and glxinfo to confirm that drirc.d/00-mesa-defaults.conf is now found so this should be good to go if there are no objections." - anyway, at least it works now).
