From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Thu, 03 Jun 2021 12:14:37 +0000
Message-ID: <125418.rc644740564@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc644518534@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc644518534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r644740564
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/machine.py b/nixos/lib/test-driver/lib/machine.py
> @@ -0,0 +1,794 @@
> [...]
> +
> +        nest_op = getattr(self.log_machinestate, "nested", None)
> +        if callable(nest_op):
> +            self.nested = nest_op
> +        else:
> +            self.nested = dummy_nest
> +
> +        # Can be used in child classes

I like the callback more even if it's probanly "unpythonic". It's "pynix" in a sense. :smile:

Overlooked this.
