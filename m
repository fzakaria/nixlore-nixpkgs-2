From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Sun, 06 Feb 2022 09:16:46 +0000
Message-ID: <157161.rc800150578@nixpkgs.nixlore.dev>
In-Reply-To: <157161.patch.4e8bd51329d1@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.patch.4e8bd51329d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r800150578
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -32,6 +33,29 @@ def get_tmp_dir() -> Path:
>      return tmp_dir
>  
>  
> +@contextmanager
> +def must_raise(
> +    regex: str,

add a short explanation
