From: "rongxuanhong" <rongxuanhong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to build gcc9.4 due to signal 11 (Segmentation fault)
Date: Sun, 05 Dec 2021 08:45:42 +0000
Message-ID: <148391.c986189199@nixpkgs.nixlore.dev>
In-Reply-To: <148391@nixpkgs.nixlore.dev>
References: <148391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148391#issuecomment-986189199
X-GitHub-Login: rongxuanhong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks for you explaination. I understand why it built with bootstrap. And if I overlay the `gcc9` on `aarch64-linux`，it indeed build with bootstrap，but it  failed in bootstrap for relative dependencies.
