From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 01:06:50 +0000
Message-ID: <125418.rc645223177@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc645145224@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc645145224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645223177
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,175 @@
> [...]
> +
> +from machine import Machine, NixStartScript
> +
> +
> +class VLan ():
> +    def __init__(self, nr: int, tmp_dir: str):
> +        self.nr = nr
> +        self.socket_dir = os.path.join(tmp_dir, f"vde{self.nr}.ctl")

done :+1: also `.format()` -> `f""`
