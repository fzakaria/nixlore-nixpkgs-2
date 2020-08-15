From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Use args ? attr for passthru (closes #94246)
Date: Sat, 15 Aug 2020 19:04:05 +0000
Message-ID: <94251.c674436315@nixpkgs.nixlore.dev>
In-Reply-To: <94251@nixpkgs.nixlore.dev>
References: <94251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94251#issuecomment-674436315
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks!

But now I am a bit worried about the test results. [ofBorg is claiming this changes the output hash of quite a lot of packages.](https://gist.github.com/GrahamcOfBorg/8169f996512af2d66fc41cc725e986bf).

I mean this could be completely harmless but I am a bit worried about it. And would feel much more at ease if we were to know, how those packages changed. It is my understanding that this change is not supposed to change packages, is it?
