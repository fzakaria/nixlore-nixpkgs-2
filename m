From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wev fails to run on Gnome
Date: Sun, 22 Jan 2023 13:57:53 +0000
Message-ID: <162026.c1399495184@nixpkgs.nixlore.dev>
In-Reply-To: <162026@nixpkgs.nixlore.dev>
References: <162026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162026#issuecomment-1399495184
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like I forgot to reply here. The issue is that wev requires `wl_seat` version 6 while GNOME/Mutter apparently only implemented version 5 of that interface at that time so I consider this a GNOME/Mutter "issue" (or rather a limitation).

I assume that Mutter supports the newer interface version by now so we can likely close this issue then?
