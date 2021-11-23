From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd (pid 1) segfault on nixos-rebuild switch on nixos-unstable, perhaps unmountable mountpoint related?
Date: Tue, 23 Nov 2021 11:59:01 +0000
Message-ID: <147103.c976443127@nixpkgs.nixlore.dev>
In-Reply-To: <147103@nixpkgs.nixlore.dev>
References: <147103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147103#issuecomment-976443127
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(note on symbols: I've rebuilt with -ggdb and dontStrip = true as per https://nixos.wiki/wiki/Debug_Symbols
if we can afford the storage, I'd say all core system packages (everything that gets installed on a minimal system) should have separateDebugInfo = true, that'd be really convenient if one could just pull debuginfos like this)

with symbols the crash is a lot easier to deal with, I've updated the upstream ticket and it should hopefully get fixed quickly.
