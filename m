From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Integration Test Driver: Improve documentation, Sync Docs with Code docstrings
Date: Sun, 09 Jul 2023 11:59:25 +0000
Message-ID: <242135.rc1257469439@nixpkgs.nixlore.dev>
In-Reply-To: <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
References: <242135@nixpkgs.nixlore.dev> <242135.patch.846ad444c722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242135#discussion_r1257469439
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -897,6 +1017,10 @@ def console_matches(_: Any) -> bool:
>      def send_key(
>          self, key: str, delay: Optional[float] = 0.01, log: Optional[bool] = True
>      ) -> None:
> +        """
> +        Simulate pressing keys on the virtual keyboard, e.g.,
> +        `send_key("ctrl-alt-delete")`.

Could you add a link that details the syntax?
