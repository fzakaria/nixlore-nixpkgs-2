From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Mon, 27 Sep 2021 07:12:03 +0000
Message-ID: <126713.rc716416545@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc693011512@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc693011512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r716416545
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -908,47 +1011,223 @@ def unblock(self) -> None:
> [...]
> +
> +class Driver:
> +    """A handle to the driver that sets up the environment
> +    and runs the tests"""
> +
> +    tests: str
> +    vlans: List[VLan]
> +    machines: List[Machine]

i surely do!
