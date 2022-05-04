From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Wed, 04 May 2022 12:43:20 +0000
Message-ID: <119942.c1117268449@nixpkgs.nixlore.dev>
In-Reply-To: <119942@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#issuecomment-1117268449
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being able to do the following is super cool, can we get that documented?

```nix
hello.overrideAttrs (old: { version = "2.11"; src = old.src.overrideAttrs (old: { outputHash = "sha256-jJzgVy08RO0GcOsc3pgFhOA4tvYsJf396O8SjeFQBL0="; }); })
```
