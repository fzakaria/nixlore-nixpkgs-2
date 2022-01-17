From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Mon, 17 Jan 2022 11:11:11 +0000
Message-ID: <127902.c1014402871@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1014402871
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the process of [integrating macport into the generic emacs drv](https://github.com/NixOS/nixpkgs/pull/155360), I also wanted to make it build on regular stdenv and ran across this issue.

What I've noticed though: The crash only happens sometimes. If you run it a couple times, you get a Window that works just as expected though it did crash later on me.    
This leads me to believe it's either a bug in the GUI handling of macport or it's because of our use of ancient system libraries.
