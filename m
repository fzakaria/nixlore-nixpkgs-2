From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: fix MinGW link failures with import libs
Date: Mon, 06 Mar 2023 13:05:16 +0000
Message-ID: <219831.c1456097418@nixpkgs.nixlore.dev>
In-Reply-To: <219831@nixpkgs.nixlore.dev>
References: <219831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219831#issuecomment-1456097418
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 219831` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- wine64 (wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull

  1 package built:

- dxvk
