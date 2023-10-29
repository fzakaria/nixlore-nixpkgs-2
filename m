From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Sun, 29 Oct 2023 15:05:38 +0000
Message-ID: <231951.c1784138513@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1784138513
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not wrong, those triples are LLVM 17 specific…

```
❯ git tag --contains 30198bd788f4b0edd6b8978fe337b3aedd9df337
llvmorg-17.0.0
llvmorg-17.0.0-rc1
llvmorg-17.0.0-rc2
llvmorg-17.0.0-rc3
llvmorg-17.0.0-rc4
llvmorg-17.0.1
llvmorg-17.0.2
llvmorg-17.0.3
llvmorg-18-init
```

I was wondering why the whole thing was exploding in LLVM16…
