From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: evince on macos
Date: Sat, 01 Jul 2023 10:15:08 +0000
Message-ID: <240823.c1615828906@nixpkgs.nixlore.dev>
In-Reply-To: <240823@nixpkgs.nixlore.dev>
References: <240823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240823#issuecomment-1615828906
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to build fine at least, just needs to have `meta.platforms` expanded to `unix`.
https://github.com/NixOS/nixpkgs/blob/b72aa95f7f096382bff3aea5f8fde645bca07422/pkgs/desktops/gnome/core/evince/default.nix#L140
![Screenshot_macOS_2023-07-01_12:09:56](https://github.com/NixOS/nixpkgs/assets/23431373/234aa1a9-ea86-4539-8416-d23faa55831e)
