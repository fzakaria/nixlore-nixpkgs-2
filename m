From: "tianyaochou" <tianyaochou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clisp on x86_64-darwin in preConfigure
Date: Fri, 29 Sep 2023 16:29:11 +0000
Message-ID: <258050.c1741178135@nixpkgs.nixlore.dev>
In-Reply-To: <258050@nixpkgs.nixlore.dev>
References: <258050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258050#issuecomment-1741178135
X-GitHub-Login: tianyaochou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I wasn't clear. It fails at `preConfigure` stage, where the derivation configures modules. I did succeed to build it with
```
unpackPhase
cd source
patchPhase
./configure --with-readline=true
cd src
make
```

Is there any difference in the way to build the package in nixpkgs from this?
