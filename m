From: "Paulemeister" <Paulemeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernation resume fails when Nixos upgraded from 20.09 to 22.05
Date: Mon, 08 Jun 2026 21:58:42 +0000
Message-ID: <184568.c4653912762@nixpkgs.nixlore.dev>
In-Reply-To: <184568@nixpkgs.nixlore.dev>
References: <184568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184568#issuecomment-4653912762
X-GitHub-Login: Paulemeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i seem to have the same problem on a framework 16, ryzen 5 7640 U. no nvidia on the system. I thought the failure to resume might be the mt7021e failing to resume from sleep. but running `journalctl -o short-precise -k -b -1` for most boots the last line is the same as here
