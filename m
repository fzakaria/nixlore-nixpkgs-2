From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: support -m32 on ppc64le
Date: Sat, 27 Feb 2021 22:01:58 +0000
Message-ID: <112843.c787186948@nixpkgs.nixlore.dev>
In-Reply-To: <112843@nixpkgs.nixlore.dev>
References: <112843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112843#issuecomment-787186948
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien grub's 32-bit binaries run on bare metal and are compiled with `-nostdlib`. Your snippet works on x86_64-linux if you add that argument.
