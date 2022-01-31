From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 7zz: compile optimized assembly code for x86_64
Date: Mon, 31 Jan 2022 09:11:07 +0000
Message-ID: <157305.c1025521464@nixpkgs.nixlore.dev>
In-Reply-To: <157305@nixpkgs.nixlore.dev>
References: <157305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157305#issuecomment-1025521464
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor thing. I suggest you introduce a `useUasm = stdenv.isx86_64;` variable and do the conditionals based on that instead. It communicates intent better as *technically* you set `MY_ASM=uasm` because you want to use `uasm` - not because you're on 64bit Linux .
