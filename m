From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stoken: fix cross compilation
Date: Sat, 18 Dec 2021 20:22:32 +0000
Message-ID: <150949.c997279855@nixpkgs.nixlore.dev>
In-Reply-To: <150949@nixpkgs.nixlore.dev>
References: <150949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150949#issuecomment-997279855
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build . -A pkgsCross.aarch64-multiplatform.stoken` fails to build because of a gtk dependency, how do you test ?
