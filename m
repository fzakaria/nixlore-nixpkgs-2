From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCSX2 GUI functions poorly on Sway
Date: Wed, 25 Nov 2020 04:34:09 +0000
Message-ID: <104850.c733457763@nixpkgs.nixlore.dev>
In-Reply-To: <104850@nixpkgs.nixlore.dev>
References: <104850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104850#issuecomment-733457763
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run sway myself. PCSX2 currently does not run in a wayland environment, try to rerun it with `GDK_BACKEND=x11`, this should fix your issues.
