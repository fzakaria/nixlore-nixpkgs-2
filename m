From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Sun, 06 Jun 2021 12:13:52 +0000
Message-ID: <125418.rc646124124@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc646015752@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc646015752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r646124124
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,165 @@
> [...]
> +        vlan_symbols = {
> +            f"vlan{v.nr}": self.vlans[idx] for idx, v in enumerate(self.vlans)
> +        }
> +        print(
> +            "Available Symbols:\n    "
> +            + ", ".join(map(lambda m: m.name, self.machines))
> +            + "  -  "
> +            + ", ".join(map(lambda v: f"vlan{v.nr}", self.vlans))

> There is also no reason to change this at all.

Well, if one looks closely enough through our past discussion, one will be able to spot a few. One might agree/disagree that those are valid and need be acted upon.
