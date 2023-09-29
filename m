From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] dump_syms: 2.2.1 -> 2.2.2
Date: Fri, 29 Sep 2023 03:16:55 +0000
Message-ID: <255000.c1740254137@nixpkgs.nixlore.dev>
In-Reply-To: <255000@nixpkgs.nixlore.dev>
References: <255000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255000#issuecomment-1740254137
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs a newer rust version.

```
       > error: package `clap_lex v0.5.1` cannot be built because it requires rustc 1.70.0 or newer, while the currently active rustc version is 1.69.0
       > Either upgrade to rustc 1.70.0 or newer, or use
       > cargo update -p clap_lex@0.5.1 --precise ver
       > where `ver` is the latest version of `clap_lex` supporting rustc 1.69.0
