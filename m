From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meraki-cli: init at 1.5.0
Date: Thu, 06 Apr 2023 21:01:59 +0000
Message-ID: <222266.c1499627107@nixpkgs.nixlore.dev>
In-Reply-To: <222266@nixpkgs.nixlore.dev>
References: <222266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222266#issuecomment-1499627107
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream has two of their test cases backwards... https://github.com/PackeTsar/meraki-cli/blob/9f0fcb6793b2b107b2507b6605906b9d82b2929a/tests/test_upgrade.py#L34-L40
> 
> It looks like `TestUpgrade.testUpgradeSDKOnly` (which should be `testUpgradeEager` but upstream typo'd it) fails on x86_64-darwin and I've no clue why it doesn't fail on more platforms because it tries to do a `pip upgrade`?
> 
> Given every single one of the upgrade tests calls `pip` and if the tests were working they should probably be failing, can you also add `TestUpgrade` to `disabledTests` too

Sure thing.
