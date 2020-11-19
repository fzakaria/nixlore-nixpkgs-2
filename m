From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nixos/release-small: add amazonImage
Date: Thu, 19 Nov 2020 22:49:10 +0000
Message-ID: <104323.c730685309@nixpkgs.nixlore.dev>
In-Reply-To: <104323@nixpkgs.nixlore.dev>
References: <104323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104323#issuecomment-730685309
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```[grahamc@Petunia:~/projects/github.com/NixOS/nixpkgs]$ nix-instantiate ./nixos/release-small.nix -A nixos.amazonImage.x86_64-linux
warning: unknown setting 'extra-sandbox-paths'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/c8mbqaw5kjd92yaw6pmx2bhp1y0hy0wp-nixos-amazon-image-20.09beta-185971.gfedcba-x86_64-linux.drv
```
