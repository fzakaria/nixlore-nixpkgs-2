From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blahtexml: init at 0.9+unstable=20200516
Date: Sun, 28 Nov 2021 18:31:15 +0000
Message-ID: <147594.c981130496@nixpkgs.nixlore.dev>
In-Reply-To: <147594@nixpkgs.nixlore.dev>
References: <147594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147594#issuecomment-981130496
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> blahtexml> g++ -I. -ISource -ISource/BlahtexCore -ISource/BlahtexXMLin -O2 -c Source/UnicodeConverter.cpp -o bin-blahtex/UnicodeConverter.o
> blahtexml> Assembler messages:
> blahtexml> Fatal error: can't create bin-blahtex/UnicodeConverter.o: No such file or directory

Lesson: do not enabling parallel building unless absolutely sure. Reverted to default. It should work now.
