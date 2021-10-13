From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update crystal (init 1.1.1, 1.2.0)
Date: Wed, 13 Oct 2021 21:27:11 +0000
Message-ID: <141572.c942734283@nixpkgs.nixlore.dev>
In-Reply-To: <141572@nixpkgs.nixlore.dev>
References: <141572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141572#issuecomment-942734283
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently building 1.1.1 and 1.2.0 since there was a `crystal_1_0` decided to add this two versions as `crystal_1_1` and `crystal_1_2`.

Though upstream indicates that these releases (and all on the 1.x line) should be backwards compatible: https://crystal-lang.org/2021/03/22/crystal-1.0-what-to-expect.html

> After this release, everyone can expect that, at least for any future 1.x version, your code can still compile and work without any significant incompatibility. Language and standard library features won’t be removed or changed in any way that could prevent existing code from compiling and working. The built-in standard library will continue to be enriched but always with backward compatibility in mind.
