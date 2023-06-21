From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cross-compiling knot-resolver fails on LMDB check
Date: Wed, 21 Jun 2023 16:33:16 +0000
Message-ID: <239014.c1601165422@nixpkgs.nixlore.dev>
In-Reply-To: <239014@nixpkgs.nixlore.dev>
References: <239014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239014#issuecomment-1601165422
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, well runtime tests like
```
Checking that 'http' module loads, i.e. lua search paths work:
```
aren't really what "we" normally want to do when cross-compiling.
