From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Sun, 06 Feb 2022 09:22:20 +0000
Message-ID: <157161.rc800151208@nixpkgs.nixlore.dev>
In-Reply-To: <157161.patch.d69c7985529a@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.patch.d69c7985529a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r800151208
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -804,23 +807,26 @@ def screen_matches(last: bool) -> bool:
> [...]
> -                    self.sleep(1)
> -                    continue
> -                console.seek(0)
> -                matches = re.search(regex, console.read())
> -                if matches is not None:
> -                    return
> +                    return False
> +                # TODO: call run_callbacks() here

I suspect this is for future work
