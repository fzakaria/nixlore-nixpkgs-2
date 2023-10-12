From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init at 21
Date: Thu, 12 Oct 2023 16:17:24 +0000
Message-ID: <259820.c1759943597@nixpkgs.nixlore.dev>
In-Reply-To: <259820@nixpkgs.nixlore.dev>
References: <259820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259820#issuecomment-1759943597
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temurin bins for `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin` have been published (plus Alpine versions of `x86_64` and `aarch64`), so those are now in sources. Still waiting for `x64_64-darwin` and probably `arm32-linux`, so not marking as ready yet, but very close!

For those wanting to test it out, you can with flakes with 
```
nix run github:Infinidoge/nixpkgs/feat/temurin-bin-21#temurin-bin-21
```
