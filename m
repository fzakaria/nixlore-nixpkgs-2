From: "HariAmoor-professional" <HariAmoor-professional@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql.pkgs.citus: init at 11.3.0
Date: Sat, 03 Jun 2023 04:04:33 +0000
Message-ID: <235441.c1574625985@nixpkgs.nixlore.dev>
In-Reply-To: <235441@nixpkgs.nixlore.dev>
References: <235441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235441#issuecomment-1574625985
X-GitHub-Login: HariAmoor-professional
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 235441` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:
github
- postgresql11JitPackages.citus
- postgresql11Packages.citus
- postgresql12JitPackages.citus
- postgresql12Packages.citus

  6 packages built:

- postgresql13JitPackages.citus
- postgresql13Packages.citus
- postgresqlJitPackages.citus (postgresql14JitPackages.citus)
- postgresql14Packages.citus
- postgresql15JitPackages.citus
- postgresql15Packages.citus

Does anyone know why `nixpkgs-review` insists on building the package for PostgreSQL v11 and v12 when I request `postgresql.compareVersion "13" >= 0` in `passthru.versionCheck` of the `HEAD` commit?
