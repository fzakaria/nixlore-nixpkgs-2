From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions for contributing to nixpkgs docs do not work
Date: Mon, 31 May 2021 19:03:37 +0000
Message-ID: <124743.c851639350@nixpkgs.nixlore.dev>
In-Reply-To: <124743@nixpkgs.nixlore.dev>
References: <124743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124743#issuecomment-851639350
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That also gives me a bunch of errors as well, but different ones:
```
stdenv/stdenv.chapter.xml:1: parser error : Document is empty

^
manual.xml:18: element include: XInclude error : could not load stdenv/stdenv.chapter.xml, and no fallback was found
```

For a bunch of files.

I managed to write some updates to the docs and validated them just using the `nix-build` command, but it's a bit unfortunate that just following the instructions literally doesn't work.
