From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kresd.listenPlain says it supports ListenStream syntax from systemd.socket but doesn't
Date: Tue, 04 Jan 2022 18:18:25 +0000
Message-ID: <153485.c1005059404@nixpkgs.nixlore.dev>
In-Reply-To: <153485@nixpkgs.nixlore.dev>
References: <153485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153485#issuecomment-1005059404
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it no longer uses systemd sockets anymore, and instead there are a few in-nix regexps that convert them.  It might not be perfect.

Either way, the interface spec should _surely_ be part of the IPv6 already, i.e. `"[fe80::1%ofborg]:53"` &ndash; and I think that should work (the generated lua config looks OK).
