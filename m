From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bbr cannot be used on default kernel for `aarch64`, `CONFIG_TCP_CONG_BBR` is not set
Date: Mon, 11 Oct 2021 03:24:03 +0000
Message-ID: <141051.c939648264@nixpkgs.nixlore.dev>
In-Reply-To: <141051@nixpkgs.nixlore.dev>
References: <141051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141051#issuecomment-939648264
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also set up an `amd64` box with the same config and find that I can set bbr. It's wired. I tried to `grep` nixpkgs but didn't find out what cause the difference.
