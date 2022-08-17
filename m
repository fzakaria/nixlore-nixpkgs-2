From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: partially unbreak by making Ada support optional
Date: Wed, 17 Aug 2022 16:15:56 +0000
Message-ID: <187068.c1218231374@nixpkgs.nixlore.dev>
In-Reply-To: <187068@nixpkgs.nixlore.dev>
References: <187068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187068#issuecomment-1218231374
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds just fine using `nix-shell --pure` and https://review.coreboot.org/c/coreboot/+/66835

I applied the first two of your patches locally on nixpkgs master. The [build.log](https://github.com/NixOS/nixpkgs/files/9364545/build.log). Not sure what is wrong here.
