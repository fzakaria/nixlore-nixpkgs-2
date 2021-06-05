From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Sat, 05 Jun 2021 18:46:44 +0000
Message-ID: <125418.rc646023181@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc646015464@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc646015464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r646023181
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,165 @@
> [...]
> +            for s in scripts:
> +                yield NixStartScript(s)
> +
> +        self.machines = [
> +            machine_class(
> +                start_command=cmd,
> +                keep_vm_state=keep_vm_state,
> +                name=cmd.machine_name,

Since I don't see a pareto-improvement here, I don't plan to change this and will resolve.

If you disagree, and want to convince me otherwise, I suggest we follow up on the matrix chat, ok?
