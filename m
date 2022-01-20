From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: run callbacks during Machine.wait_for_console_text
Date: Thu, 20 Jan 2022 09:51:43 +0000
Message-ID: <155730.rc788587407@nixpkgs.nixlore.dev>
In-Reply-To: <155730.patch.39e3d48b023a@nixpkgs.nixlore.dev>
References: <155730@nixpkgs.nixlore.dev> <155730.patch.39e3d48b023a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155730#discussion_r788587407
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -10,6 +11,20 @@
>  from test_driver.polling_condition import PollingCondition
>  
>  
> +@contextmanager
> +def must_raise(

it looks like this isn't used anywhere, or ist it just too early in the morning for me?
