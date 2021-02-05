From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: 2021.2.0 -> 2021.2.1
Date: Fri, 05 Feb 2021 18:16:07 +0000
Message-ID: <112038.c774200746@nixpkgs.nixlore.dev>
In-Reply-To: <112038@nixpkgs.nixlore.dev>
References: <112038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112038#issuecomment-774200746
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 112038` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 6 packages built:
> 
> I guess that's an issue at my end as @SuperSandro2000's report show no failure.
> 
> ```shell
>   ERROR tests/components/sun/test_init.py::test_setting_rising[pyloop] - Runtim...
> ```

How many test jobs does it start for you?

Edit: That's just a race condition, could happen to anyone, doesn't to me....
