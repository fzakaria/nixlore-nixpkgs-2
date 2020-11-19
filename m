From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-small: add amazonImage
Date: Thu, 19 Nov 2020 22:50:47 +0000
Message-ID: <104322.c730685907@nixpkgs.nixlore.dev>
In-Reply-To: <104322@nixpkgs.nixlore.dev>
References: <104322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104322#issuecomment-730685907
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[grahamc@Petunia:~/projects/github.com/NixOS/nixpkgs]$ nix-instantiate ./nixos/release-small.nix -A nixos.amazonImage.x86_64-linux
warning: unknown setting 'extra-sandbox-paths'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/d2hj1g0y53760pchvar7gi6ypygvd6cp-nixos-amazon-image-21.03pre56789.gfedcba-x86_64-linux.drv
```
