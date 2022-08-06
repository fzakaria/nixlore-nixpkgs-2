From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs: 1.48.0 -> 1.48.4
Date: Sat, 06 Aug 2022 20:21:30 +0000
Message-ID: <185015.c1207277427@nixpkgs.nixlore.dev>
In-Reply-To: <185015@nixpkgs.nixlore.dev>
References: <185015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185015#issuecomment-1207277427
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes wrapping by a shell script interferes with $0. you can use makeBinaryWrapper instead to solve it (https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper)
