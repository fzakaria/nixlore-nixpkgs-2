From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeezer: init at 2.5.4
Date: Sat, 25 Jul 2020 12:46:05 +0000
Message-ID: <93816.c663851662@nixpkgs.nixlore.dev>
In-Reply-To: <93816@nixpkgs.nixlore.dev>
References: <93816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93816#issuecomment-663851662
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One big drawback about this is the need for VST2 SDK… I don't think we can merge this as is in nixpkgs, for licensing matters.

I'm open to suggestions on how to fix this, it would be nice to have squeezer-vst available in nixos by default, for audio people like myself.

I could cheat and bundle pre-built binary vst, but I find it silly to do so, when the project is GPLv3
