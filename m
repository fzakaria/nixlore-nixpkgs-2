From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xinit: startx upstream script creates a buggy X environment and requires patching
Date: Sun, 02 Aug 2020 20:45:38 +0000
Message-ID: <94375.c667722687@nixpkgs.nixlore.dev>
In-Reply-To: <94375@nixpkgs.nixlore.dev>
References: <94375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94375#issuecomment-667722687
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@solna86 thank you for clarifying. If the situation can be improved by appying some simple patches to `xorg.xinit`, I'm fine with that. But we should also take care not to break existing installations or other packages depending on `xorg.xinit`.

> Hence, a ~/.xinitrc that works in another systemd-based distribution like Arch won't work in NixOS without lots of modifications. 

Maybe we can try to get a little closer but let's not expect 100%  compatiblity. There is no common standard for X session startup, and some differences between distros are normal.
