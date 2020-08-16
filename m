From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 16 Aug 2020 13:52:00 +0000
Message-ID: <92708.c674529224@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-674529224
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fetchpatch` function takes a `name = ` argument - it would be helpful if you used that to label these patches appropriately. Additionally, if you name a patch something like `name = "CVE-1234-1234.patch"`, automated vulnerability scanners like https://broken.sh should be able to pick it up as "fixed".
