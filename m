From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/test-driver: modernize project setup and switch to new, stricter linting/type checking settings
Date: Sat, 30 Sep 2023 08:36:56 +0000
Message-ID: <258165.rc1341930775@nixpkgs.nixlore.dev>
In-Reply-To: <258165.patch.f1450e660f4a@nixpkgs.nixlore.dev>
References: <258165@nixpkgs.nixlore.dev> <258165.patch.f1450e660f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258165#discussion_r1341930775
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -236,14 +236,14 @@ class LegacyStartCommand(StartCommand):
>  
>      def __init__(
>          self,
> -        netBackendArgs: Optional[str] = None,
> -        netFrontendArgs: Optional[str] = None,
> +        netBackendArgs: Optional[str] = None,  # noqa: N803

Might be worth renaming this in future PRs to match python's naming standards.
