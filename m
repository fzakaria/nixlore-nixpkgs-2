From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: move makeWrapper to nativeBuildInputs
Date: Wed, 04 Aug 2021 17:37:51 +0000
Message-ID: <132685.r722560505@nixpkgs.nixlore.dev>
In-Reply-To: <132685@nixpkgs.nixlore.dev>
References: <132685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132685#pullrequestreview-722560505
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mind targeting staging instead? This will incur a couple of rebuilds that are costly (e.g. all the nixos tests + whatever depends on qemu).
