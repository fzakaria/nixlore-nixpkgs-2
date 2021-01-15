From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootNanoPCT4: Init at 2021.01
Date: Fri, 15 Jan 2021 20:16:16 +0000
Message-ID: <109423.c761175481@nixpkgs.nixlore.dev>
In-Reply-To: <109423@nixpkgs.nixlore.dev>
References: <109423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109423#issuecomment-761175481
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was this done on the device itself? The exact instructions I shared were to cross-compile from an x86_64 system.

To do it on the AArch64 system:

```
 $ nix-build -A ubootNanoPCT4
```
