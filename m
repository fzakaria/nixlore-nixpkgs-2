From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG]: e2fsck has unsupported feature(s): FEATURE_C12
Date: Wed, 21 Jun 2023 11:36:52 +0000
Message-ID: <229450.c1600675559@nixpkgs.nixlore.dev>
In-Reply-To: <229450@nixpkgs.nixlore.dev>
References: <229450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229450#issuecomment-1600675559
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe boot from a live medium of Arch to shrink the partition there, so that NixOS install doesn't need to touch the existing / ? (BTW, I have used two separate UEFI system partitions on the same disk, this is motherboard-dependent, but with some laptops it works fine)
