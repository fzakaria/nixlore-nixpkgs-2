From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Wed, 02 Mar 2022 09:36:49 +0000
Message-ID: <161158.c1056685995@nixpkgs.nixlore.dev>
In-Reply-To: <161158@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#issuecomment-1056685995
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/a-m-joseph/mips64-nixpkgs-qemu/pull/1/files

Merged, thanks for catching that.

I also added another commit that avoids having `shellHook` duplicate what's already in `builder`/`args`.
