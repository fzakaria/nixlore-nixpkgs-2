From: "zzywysm" <zzywysm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/generic/make-derivation.nix: always set NIX_HARDENING_ENABLE
Date: Thu, 12 Oct 2023 20:36:24 +0000
Message-ID: <206490.c1760331175@nixpkgs.nixlore.dev>
In-Reply-To: <206490@nixpkgs.nixlore.dev>
References: <206490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206490#issuecomment-1760331175
X-GitHub-Login: zzywysm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Currently **the documentation incorrectly claims**:~~

~~> The following flags are enabled by default and might require disabling with hardeningDisable if the program to package is incompatible.~~
~~> format [...] stackprotector [...] fortify [...] pic [...] strictoverflow [...] relro [...] bindnow~~

~~_(Source: https://nixos.org/manual/nixpkgs/stable/#sec-hardening-in-nixpkgs )_~~

~~I believe we should go forward with this pull request so that the documentation matches the reality.~~

Whoopsie, the discussion in https://github.com/NixOS/nixpkgs/pull/260751 suggests I was wrong.
