From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: on Darwin build machine, cross compiling to iOS simulator host fails with infinite recursion
Date: Mon, 02 Dec 2024 17:57:16 +0000
Message-ID: <177557.c2512292646@nixpkgs.nixlore.dev>
In-Reply-To: <177557@nixpkgs.nixlore.dev>
References: <177557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177557#issuecomment-2512292646
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgsCross.iphone64-simulator.hello

This now fails with:

```
error: Unsupported sdk: 14.3
```

> I have the same issue cross compiling aarch64-darwin from x86_64-darwin

This seems to work now, `pkgsCross.aarch64-darwin.hello` evaluates fine for me on x86_64-darwin. I didn't let the whole build run through..
