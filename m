From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/update-users-groups: fix cross compilation
Date: Mon, 28 Aug 2023 12:29:11 +0000
Message-ID: <251850.c1695611666@nixpkgs.nixlore.dev>
In-Reply-To: <251850@nixpkgs.nixlore.dev>
References: <251850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251850#issuecomment-1695611666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR drops the DateTime dependency in favour of TimePiece, which has
> less dependencies and whose closure does cross compile.

That's great! I already wanted to complain about those new depedencies:

```
perl: +37.8 KiB
perl5.38.0-B-Hooks-EndOfScope: ∅ → 0.24, +19.2 KiB
perl5.38.0-CPAN-Meta-Check: ∅ → 0.014
perl5.38.0-Class-Data-Inheritable: ∅ → 0.08
perl5.38.0-Class-Inspector: ∅ → 1.36, +24.3 KiB
perl5.38.0-Class-Singleton: ∅ → 1.6, +15.4 KiB
perl5.38.0-DateTime: ∅ → 1.54, +205.6 KiB
perl5.38.0-DateTime-Locale: ∅ → 1.28, +14837.5 KiB
perl5.38.0-DateTime-TimeZone: ∅ → 2.44, +6846.5 KiB
perl5.38.0-Devel-StackTrace: ∅ → 2.04, +26.5 KiB
perl5.38.0-Dist-CheckConflicts: ∅ → 0.11, +13.0 KiB
perl5.38.0-Eval-Closure: ∅ → 0.14, +12.7 KiB
perl5.38.0-Exception-Class: ∅ → 1.44, +36.8 KiB
perl5.38.0-File-ShareDir: ∅ → 1.118, +23.9 KiB
perl5.38.0-MRO-Compat: ∅ → 0.13, +13.7 KiB
perl5.38.0-Module-Implementation: ∅ → 0.09, +11.4 KiB
perl5.38.0-Module-Runtime: ∅ → 0.016, +19.3 KiB
perl5.38.0-Package-Stash: ∅ → 0.39, +29.1 KiB
perl5.38.0-Params-ValidationCompiler: ∅ → 0.30, +44.4 KiB
perl5.38.0-Role-Tiny: ∅ → 2.001004, +26.5 KiB
perl5.38.0-Specio: ∅ → 0.46, +272.2 KiB
perl5.38.0-Sub-Exporter-Progressive: ∅ → 0.001013, +8.2 KiB
perl5.38.0-Sub-Identify: ∅ → 0.14, +23.4 KiB
perl5.38.0-Sub-Quote: ∅ → 2.006006, +31.2 KiB
perl5.38.0-Test-Requires: ∅ → 0.11
perl5.38.0-namespace-autoclean: ∅ → 0.29, +15.4 KiB
perl5.38.0-namespace-clean: ∅ → 0.27, +19.8 KiB
```
