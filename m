From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: run callbacks during Machine.wait_for_console_text
Date: Thu, 20 Jan 2022 09:59:17 +0000
Message-ID: <155730.rc788595214@nixpkgs.nixlore.dev>
In-Reply-To: <155730.rc788587407@nixpkgs.nixlore.dev>
References: <155730@nixpkgs.nixlore.dev> <155730.rc788587407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155730#discussion_r788595214
X-GitHub-Login: Synthetica9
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

No it was too late at night last night I guess. I packaged all prerequisites for the I wrote for #155622 into one pr, should've mentioned that. I also wrote a similar local function in #154168, and it seems like it would be more generally useful so I thought it would be best to just provide it within the test driver
