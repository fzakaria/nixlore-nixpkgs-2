From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/gnupg: init
Date: Mon, 06 Feb 2023 12:24:31 +0000
Message-ID: <214910.rc1097312176@nixpkgs.nixlore.dev>
In-Reply-To: <214910.rc1097231712@nixpkgs.nixlore.dev>
References: <214910@nixpkgs.nixlore.dev> <214910.rc1097231712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214910#discussion_r1097312176
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/logger.py b/nixos/lib/test-driver/test_driver/logger.py
> @@ -77,6 +78,15 @@ def drain_log_queue(self) -> None:
>          except Empty:
>              pass
>  
> +    @contextmanager
> +    def paused(self) -> Iterator[None]:
> +        """
> +        Suspends all logging operations

Exactly, see the commit [message](https://github.com/NixOS/nixpkgs/pull/214910/commits/3fbba6ff51cfcc362cbcd4512fbf5f51f5c62cfd).
