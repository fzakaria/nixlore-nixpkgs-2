From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugfix: fix broken java paths in codeql environment and update to v2.11.4
Date: Wed, 21 Jun 2023 10:11:42 +0000
Message-ID: <204913.c1600566297@nixpkgs.nixlore.dev>
In-Reply-To: <204913@nixpkgs.nixlore.dev>
References: <204913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204913#issuecomment-1600566297
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've attempted to get these changes merged for the 22.05 release back in April, but they never got accepted. If there's any additional requirements for review please let me know.

Oof, sorry about that...

I ran into the same problem and fixed it in #238934 before I found your PR :/

If you fix the conflict in this PR and can explain why adding autopatchelf is needed here I'd be happy to test and merge yours. Also please fix the commit message title to start with `codeql: `
