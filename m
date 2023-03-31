From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Fri, 31 Mar 2023 19:56:35 +0000
Message-ID: <218870.c1492528307@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1492528307
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do use esoteric weirdness where you can extract the knowledge how --eval/--load arguments differ between the implementations, it shouldn't take long to fix, but nominally it is a feature difference.

I was using --eval/--load flags before, but now switched to passing Lisp code on stdin - primarily this was used to compile and load ASDF
