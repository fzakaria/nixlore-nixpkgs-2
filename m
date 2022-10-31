From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merecat: init at 2.31
Date: Mon, 31 Oct 2022 08:27:28 +0000
Message-ID: <190325.c1296755976@nixpkgs.nixlore.dev>
In-Reply-To: <190325@nixpkgs.nixlore.dev>
References: <190325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190325#issuecomment-1296755976
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The packages fails to build

> ```
> checking for crypt in -lcrypt... no
> [...]
> undefined reference to `crypt'
> ```

Looks like glibc was updated and it no longer supplies crypt stuff. Fixed by adding `libxcrypt`.
