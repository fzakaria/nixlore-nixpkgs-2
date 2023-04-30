From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu-vm: support TPM usecases
Date: Sun, 30 Apr 2023 06:42:49 +0000
Message-ID: <229035.rc1181174464@nixpkgs.nixlore.dev>
In-Reply-To: <229035@nixpkgs.nixlore.dev>
References: <229035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229035#discussion_r1181174464
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
> @@ -120,7 +129,7 @@ def generate_driver_symbols() -> None:
>      in user's test scripts. That list is then used by pyflakes to lint those
>      scripts.
>      """
> -    d = Driver([], [], "", Path())
> +    d = Driver([], [], [], "", Path())

hm we might want to switch to name the parameters to make this less messy. Can you please do it at this occasion?
