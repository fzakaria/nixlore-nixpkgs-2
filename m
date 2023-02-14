From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 9.1p1 -> 9.2p1
Date: Tue, 14 Feb 2023 10:34:32 +0000
Message-ID: <214196.c1429498346@nixpkgs.nixlore.dev>
In-Reply-To: <214196@nixpkgs.nixlore.dev>
References: <214196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214196#issuecomment-1429498346
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potential for RCE has been demonstrated: https://seclists.org/oss-sec/2023/q1/92
From what I can tell, this may or may not work on glibc malloc, but I still think this makes the issue quite more severe.

Therefore, can we backport this to 22.11? Failing that, we should do what @mweinelt suggested and at least apply the patch to 22.11.
