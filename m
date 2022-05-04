From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 04 May 2022 13:46:41 +0000
Message-ID: <119942.c1117334806@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1117334806
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah doesn't work there

```

nix-repl> libsForQt5.mkDerivation (finalAttrs: { name = "hi"; version = finalAttrs.name; } )
error: value is a function while a set was expected

nix-repl> stdenv.mkDerivation (finalAttrs: { name = "hi"; version = finalAttrs.name; } )
«derivation /nix/store/qbr9vsxv0p5lhhf26kbm5639gwyvmr32-hi.drv»
```
