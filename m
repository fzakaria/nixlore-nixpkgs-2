From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use qemu_kvm
Date: Mon, 01 Nov 2021 15:27:53 +0000
Message-ID: <144106.c956332302@nixpkgs.nixlore.dev>
In-Reply-To: <144106@nixpkgs.nixlore.dev>
References: <144106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144106#issuecomment-956332302
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I agree.  If you squint, the script that runs the VM is sort of like a compiler that produces artifacts for the virtualized architecture, so maybe we could have the host platform be the platform qemu is run on, and use the target platform for the virtualized arch?
