From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix libretro.play on gcc10
Date: Sun, 24 Jan 2021 22:45:48 +0000
Message-ID: <110650.c766453018@nixpkgs.nixlore.dev>
In-Reply-To: <110650@nixpkgs.nixlore.dev>
References: <110650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110650#issuecomment-766453018
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does fix the build, although when testing a game I get:

```
❯ retroarch
[CDROM] No sg devices found and sg kernel module is not loaded.
InitializeImpl
Error: GLX 1.2 and up are not supported
[1]    14889 segmentation fault (core dumped)  retroarch
```

Same game works fine on the last working nixpkgs version.
