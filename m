From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monkeys-audio: Fix compilation using an older version of gcc
Date: Sat, 07 May 2022 21:14:43 +0000
Message-ID: <171682.c1120291828@nixpkgs.nixlore.dev>
In-Reply-To: <171682@nixpkgs.nixlore.dev>
References: <171682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171682#issuecomment-1120291828
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a lawyer or a reviewer, but, the limit on "playback, encoding, or tagging support" doesn't cover redistribution (as in, Nix servers catching the sources and/or binaries) or academic research while "although Monkey's Audio itself will not be subjected to external licensing requirements or other viral source restrictions" breaks compatibility with copyleft licenses. So, it's not "free software" or even "open source" for that matter.

Mind you, it's not to say it can't be packaged in nixpkgs. The purpose of the ``unfree`` flag is to tell the Nix servers not to catch the binaries or sources and instead let the users download the sources and compile them on their own per the license terms.

Anyhow, again, I'm not a reviewer or a lawyer so I'm just voicing my personal opinion here.

https://opensource.org/osd
https://en.wikipedia.org/wiki/Copyleft
