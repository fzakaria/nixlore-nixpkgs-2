From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos test driver: Test are failing when busybox is installed
Date: Thu, 06 Jul 2023 15:01:07 +0000
Message-ID: <241938.c1623838550@nixpkgs.nixlore.dev>
In-Reply-To: <241938@nixpkgs.nixlore.dev>
References: <241938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241938#issuecomment-1623838550
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT, this has never worked before, the initial commit that introduced the `base64` call in october 2021 (1640359f333d8af40) already had `--wrap`.
It sounds reasonable to me though to change this to `-w` instead to improve compatibility.
