From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Thu, 10 Feb 2022 11:43:11 +0000
Message-ID: <157161.rc803588574@nixpkgs.nixlore.dev>
In-Reply-To: <157161.rc800154034@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.rc800154034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r803588574
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/ocr.py b/nixos/tests/nixos-test-driver/ocr.py
> @@ -0,0 +1,4 @@
> +machine.wait_for_x()
> +machine.succeed("xterm >&2 &")
> +machine.wait_for_text("root@", timeout=10)
> +# assert "root@" in machine.get_screen_text_variants()

Because it doesn't _quite_ work this way, I'll edit it to a variant that does work
