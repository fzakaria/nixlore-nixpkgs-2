From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 23:40:17 +0000
Message-ID: <125418.rc645905667@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc645365619@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc645365619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645905667
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
> @@ -0,0 +1,868 @@
> [...]
> +            stderr=subprocess.STDOUT,
> +            shell=True,
> +            cwd=state_dir,
> +            env=self.build_environment(state_dir, shared_dir),
> +        )
> +
> +
> +class NixStartScript(BaseStartCommand):

We can continue on https://matrix.to/#/#nixpkgs-pr-125372:matrix.org if need be and unresolve in case it's need be. Marking as resolved for now since I don't plan to change anything, at the moment.
