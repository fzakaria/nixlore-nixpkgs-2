From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.dns-lexicon: init at 3.14.1 and add aviallon to maintainers
Date: Tue, 26 Sep 2023 11:55:33 +0000
Message-ID: <255084.rc1337092634@nixpkgs.nixlore.dev>
In-Reply-To: <255084.rc1335087667@nixpkgs.nixlore.dev>
References: <255084@nixpkgs.nixlore.dev> <255084.rc1335087667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255084#discussion_r1337092634
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dns-lexicon/default.nix b/pkgs/development/python-modules/dns-lexicon/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  pytestFlagsArray = [
> +    "tests/"
> +  ];
> +
> +  disabledTestPaths = [
> +    "tests/providers/test_auto.py"
> +    "tests/providers/test_namecheap.py"

Both of these tests try to access the network
