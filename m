From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG: Tools in $out/libexec inaccessible
Date: Wed, 13 Jul 2022 22:57:29 +0000
Message-ID: <181315.c1183761608@nixpkgs.nixlore.dev>
In-Reply-To: <181315@nixpkgs.nixlore.dev>
References: <181315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181315#issuecomment-1183761608
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi I got here by trying to follow what the [Arch Wiki recommends for passphrase caching](https://wiki.archlinux.org/title/GnuPG#Configuration_2). They tell you to use `/usr/lib/something` to be fair. 

Secondly the GnuPG manual section on Helper Tools doesn't seem to mention them being internal use tools, rather provides examples and stuff on what to do with them (manual linked in original post). 

I agree that `libexec` is for internet stuff. I have no clue why the gnupg people decided to put those tools there....?

Lastly, the issue really arises when you need/want to use this and you have to fish it out of the store instead of a short `/usr/libexec/` path of a traditional distro. I feel its worth considering if nixos wants to expose these "helper tools" somehow
