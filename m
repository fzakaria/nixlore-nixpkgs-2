From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blahtexml: init at 0.9+unstable=20200516
Date: Sun, 28 Nov 2021 18:04:52 +0000
Message-ID: <147594.r817243283@nixpkgs.nixlore.dev>
In-Reply-To: <147594@nixpkgs.nixlore.dev>
References: <147594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147594#pullrequestreview-817243283
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 147594` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- blahtexml
```
blahtexml> Output written on manual.pdf (39 pages, 406493 bytes).
blahtexml> Transcript written on manual.log.
blahtexml> g++ -I. -ISource -ISource/BlahtexCore -ISource/BlahtexXMLin -O2 -c Source/UnicodeConverter.cpp -o bin-blahtex/UnicodeConverter.o
blahtexml> Assembler messages:
blahtexml> Fatal error: can't create bin-blahtex/UnicodeConverter.o: No such file or directory
blahtexml> make: *** [makefile:105: bin-blahtex/UnicodeConverter.o] Error 1
```
