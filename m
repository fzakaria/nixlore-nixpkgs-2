From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] getdata: add security patch from Debian
Date: Fri, 28 May 2021 21:35:04 +0000
Message-ID: <124713.c850688113@nixpkgs.nixlore.dev>
In-Reply-To: <124713@nixpkgs.nixlore.dev>
References: <124713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124713#issuecomment-850688113
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we use `fetchpatch` and link to https://sources.debian.org/data/main/libg/libgetdata/0.10.0-10/debian/patches/CVE-2021-20204.patch instead?

(`nixpkgs-review` happy for me, macos 10.15, nixos x86_64)
