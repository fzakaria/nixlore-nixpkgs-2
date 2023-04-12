From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: #209870 broke `llvmPackages_13.compiler-rt-libc`
Date: Wed, 12 Apr 2023 06:43:21 +0000
Message-ID: <225779.c1504747608@nixpkgs.nixlore.dev>
In-Reply-To: <225779@nixpkgs.nixlore.dev>
References: <225779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225779#issuecomment-1504747608
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


`NIX_CFLAGS_COMPILE+="v"`-then-`nuke-refs`-then-`diff` gives:

![screenshot-20230411-233347](https://user-images.githubusercontent.com/54836058/231371239-ba75de84-3a6b-4481-93f6-c1404b637dfd.png)
