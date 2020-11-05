From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shattered-pixel-dungeon: 0.8.2d -> 0.9.0b
Date: Thu, 05 Nov 2020 18:20:37 +0000
Message-ID: <99885.c722553977@nixpkgs.nixlore.dev>
In-Reply-To: <99885@nixpkgs.nixlore.dev>
References: <99885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99885#issuecomment-722553977
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird null pointer runtime error only on arm:

```
Exception: java.lang.NullPointerException thrown from the UncaughtExceptionHandler in thread "main"
```

I wonder if it happens every time. Let's see

@GrahamcOfBorg build shattered-pixel-dungeon.passthru.tests
