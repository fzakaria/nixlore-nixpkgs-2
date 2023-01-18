From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.1.8-staging-2022-12-01_=E2=86=92?= =?utf-8?q?_2.1.8-staging-2023-01-10?=
Date: Wed, 18 Jan 2023 15:58:29 +0000
Message-ID: <207424.c1387305439@nixpkgs.nixlore.dev>
In-Reply-To: <207424@nixpkgs.nixlore.dev>
References: <207424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207424#issuecomment-1387305439
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER Precisely (I saw the error immediately after posting). The Nix file hasn't changed to support beyond 6.0, but I do want it to before 6.0 gets deprecated (provided that meta file updates too). It seems they release support after deprecation sometimes which leads to a lot of system having some surprise updates where Nixpkgs will (rightfully) downgrade the kernel. I'm in a situation on my machine where I can't boot off of LTS (5.15 I think) so I'm trying to keep this up-to-date for my own selfish reasons.
