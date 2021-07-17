From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 1.21.2 -> 1.21.3
Date: Sat, 17 Jul 2021 13:30:30 +0000
Message-ID: <130405.c881899525@nixpkgs.nixlore.dev>
In-Reply-To: <130405@nixpkgs.nixlore.dev>
References: <130405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130405#issuecomment-881899525
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am adding a backport tag because of:

- chroot: fix environment value leakage to intermediate processes (CVE-2021-3602)
