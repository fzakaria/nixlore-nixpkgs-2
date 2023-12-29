From: "adamdicarlo" <adamdicarlo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virt-Manager: Can't use UEFI in QEMU
Date: Fri, 29 Dec 2023 04:01:04 +0000
Message-ID: <115996.c1871711347@nixpkgs.nixlore.dev>
In-Reply-To: <115996@nixpkgs.nixlore.dev>
References: <115996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115996#issuecomment-1871711347
X-GitHub-Login: adamdicarlo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved this by adding `OVMF` explicitly to my `environment.systemPackages`.
