From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: enable RANDOM_TRUST_BOOTLOADER on >= 5.4
Date: Wed, 23 Mar 2022 02:59:30 +0000
Message-ID: <165355.c1075864326@nixpkgs.nixlore.dev>
In-Reply-To: <165355@nixpkgs.nixlore.dev>
References: <165355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165355#issuecomment-1075864326
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't like these options because they blanket trust all CPU and bootloader random implementations even when there are implementations that are known to be broken in common use.
