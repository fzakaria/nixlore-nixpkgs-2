From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Mon, 06 Sep 2021 19:25:32 +0000
Message-ID: <126713.rc703049440@nixpkgs.nixlore.dev>
In-Reply-To: <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r703049440
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -908,41 +1011,225 @@ def unblock(self) -> None:
> [...]
> +            os=os,
> +            create_machine=self.create_machine,
> +            subtest=subtest,
> +            run_tests=self.run_tests,
> +            join_all=self.join_all,
> +            retry=retry,
> +            serial_stdout_off=serial_stdout_off,
> +            serial_stdout_on=serial_stdout_on,

```suggestion
            serial_stdout_on=self.serial_stdout_on,
```
