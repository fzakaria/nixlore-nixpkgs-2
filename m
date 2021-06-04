From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 23:42:02 +0000
Message-ID: <125418.rc645906050@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc645361027@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc645361027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645906050
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,177 @@
> [...]
> +                machine.start()
> +
> +    def join_all(self) -> None:
> +        """Wait for all machines to shut down
> +        """
> +        with self.log.nested("waiting for all VMs to finish"):
> +            for machine in self.machines:
> +                machine.wait_for_shutdown()

We can bounce ideas back and forth in https://matrix.to/#/#nixpkgs-pr-125372:matrix.org . I don't know how to tackle this atm. Resolving meanwhile.
