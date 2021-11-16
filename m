From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seexpr: 2.11 -> 3.0.1
Date: Tue, 16 Nov 2021 20:05:17 +0000
Message-ID: <146264.c970635704@nixpkgs.nixlore.dev>
In-Reply-To: <146264@nixpkgs.nixlore.dev>
References: <146264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146264#issuecomment-970635704
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on aarch64-linux:

```
 [ 12%] Building CXX object src/SeExpr2/CMakeFiles/SeExpr2.dir/Context.cpp.o
  g++: error: unrecognized command line option '-msse4.1'
```

but probably not too hard to fix...
