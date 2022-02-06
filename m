From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Sun, 06 Feb 2022 09:45:09 +0000
Message-ID: <157161.rc800154034@nixpkgs.nixlore.dev>
In-Reply-To: <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r800154034
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/ocr.py b/nixos/tests/nixos-test-driver/ocr.py
> @@ -0,0 +1,4 @@
> +machine.wait_for_x()
> +machine.succeed("xterm >&2 &")
> +machine.wait_for_text("root@", timeout=10)
> +# assert "root@" in machine.get_screen_text_variants()

Why is this commented out?
