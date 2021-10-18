From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add aarch64 AMIs
Date: Mon, 18 Oct 2021 19:48:40 +0000
Message-ID: <140992.rc731265637@nixpkgs.nixlore.dev>
In-Reply-To: <140992.patch.5a6c43dda3f7@nixpkgs.nixlore.dev>
References: <140992@nixpkgs.nixlore.dev> <140992.patch.5a6c43dda3f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140992#discussion_r731265637
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-amis.nix b/nixos/modules/virtualisation/ec2-amis.nix
> @@ -1,371 +1,9 @@
> [...]
> -  "21.05".ap-northeast-2.hvm-ebs = "ami-0edacd41dc7700c39";
> -  "21.05".ap-south-1.hvm-ebs = "ami-0b279b5bb55288059";
> -  "21.05".ap-east-1.hvm-ebs = "ami-06dc98082bc55c1fc";
> -  "21.05".sa-east-1.hvm-ebs = "ami-04737dd49b98936c6";
> -
> -  latest = self."21.05";
> -}; in self
> +# Compatibility shim

This file produces the same contents before and after the pr.
```console
$ nix-instantiate --eval --strict --json nixos/modules/virtualisation/ec2-amis.nix  | sha256sum
8b59d23d55bdc1a8619be1ab43b3f18a32807caa28878ac2d75304c8435f5ec9
```
