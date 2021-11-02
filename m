From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use qemu_kvm
Date: Tue, 02 Nov 2021 08:59:51 +0000
Message-ID: <144106.c957238082@nixpkgs.nixlore.dev>
In-Reply-To: <144106@nixpkgs.nixlore.dev>
References: <144106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144106#issuecomment-957238082
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so maybe we could have the host platform be the platform qemu is run on, and use the target platform for the virtualized arch?

Yes, that makes sense. I'm not sure how you'd implement this: add `hostPlatform` option to change the virtualised arch or somehow reuse the cross compilation infrastructure of Nixpkgs?
