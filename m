From: "thytom" <thytom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr-gcc fails to find "-lattiny2313" when "-mmcu=attiny2313" is provided
Date: Wed, 16 Apr 2025 11:55:59 +0000
Message-ID: <193772.c2809349016@nixpkgs.nixlore.dev>
In-Reply-To: <193772@nixpkgs.nixlore.dev>
References: <193772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193772#issuecomment-2809349016
X-GitHub-Login: thytom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue, encountered the same problem with attiny24/attiny24a. Workaround above works but not really a workable solution for portability, as OP says.

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/zj4ns1a462ygh3jbs4pzyrrghp6da056-source`
```

Can confirm `atmega168pa` and `atmega88` both work as expected.
