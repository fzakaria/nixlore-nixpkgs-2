From: "Prn-Ice" <Prn-Ice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter android cannot build
Date: Mon, 16 Oct 2023 22:15:37 +0000
Message-ID: <260278.c1765358588@nixpkgs.nixlore.dev>
In-Reply-To: <260278@nixpkgs.nixlore.dev>
References: <260278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260278#issuecomment-1765358588
X-GitHub-Login: Prn-Ice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue today, I tried following the steps to set the GRADLE_OPTS parameter but that didn't work.
Rolling back to Flutter 3.10.5 via this commit 03e12d1c86caab8d415f37308dd42d90dc208785 works for me.

I can help with testing & debugging.
