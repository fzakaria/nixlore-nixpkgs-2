From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kresd.listenPlain says it supports ListenStream syntax from systemd.socket but doesn't
Date: Tue, 04 Jan 2022 18:21:00 +0000
Message-ID: <153485.c1005061159@nixpkgs.nixlore.dev>
In-Reply-To: <153485@nixpkgs.nixlore.dev>
References: <153485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153485#issuecomment-1005061159
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see that systemd is weird here, at least in docs.  So I don't know what we'll do with it.  Either shuffle it in the in-nix regexps or document as a deviation, I suppose.
