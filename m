From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: Fix Blu-ray ISO playback
Date: Tue, 25 May 2021 23:30:02 +0000
Message-ID: <122597.c848336764@nixpkgs.nixlore.dev>
In-Reply-To: <122597@nixpkgs.nixlore.dev>
References: <122597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122597#issuecomment-848336764
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for opening this PR. I have several questions:

- why can't we use a copy of this library from nixpkgs?
- i haven't really really with bluray technology much, especially the decrypting stuff, but don't we need more libraries than this? and to build libraries with non free configuration options that aren't enabled by default?
- if i dig out a bluray disc can i trivially confirm `kodi` 19 won't play the disc; can i trivially confirm this PR allows me to play the disc?

I'll try to find a bluray disc once I can buy I'm pretty sure they're packed away in some boxes and not at my house at the moment...
