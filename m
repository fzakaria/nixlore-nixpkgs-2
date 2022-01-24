From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yquake2: migrate from cmake to gnumake
Date: Mon, 24 Jan 2022 19:34:52 +0000
Message-ID: <156360.c1020469268@nixpkgs.nixlore.dev>
In-Reply-To: <156360@nixpkgs.nixlore.dev>
References: <156360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156360#issuecomment-1020469268
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@max-niederman By error, do you mean the following?
```
Loading library: libopenal.so.1
Sys_LoadLibrary failed: libopenal.so.1: cannot open shared object file: No such file or directory
Loading libopenal.so.1 failed! Disabling OpenAL.
ERROR: OpenAL failed to initialize.
```

Does the old cmake-based version exhibit the same problem?

```
Error: Couldn't load pics/colormap.pcx
```
Maybe it's the fault of `$WITH_SYSTEMDIR`. Where do you store your data files?
