From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use qemu_kvm
Date: Thu, 25 Nov 2021 22:17:17 +0000
Message-ID: <144106.c979493318@nixpkgs.nixlore.dev>
In-Reply-To: <144106@nixpkgs.nixlore.dev>
References: <144106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144106#issuecomment-979493318
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any chance this could have caused https://github.com/NixOS/nixpkgs/issues/147294? It's in the regression range for that issue, and the only other thing that looks suspicious is the kernel upgrade (5.14 -> 5.15). Admittedly the kernel upgrade looks more suspicious, but I thought I'd ask anyway.
