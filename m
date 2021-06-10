From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corectrl: init module
Date: Thu, 10 Jun 2021 23:34:47 +0000
Message-ID: <126439.rc649596401@nixpkgs.nixlore.dev>
In-Reply-To: <126439.rc649571204@nixpkgs.nixlore.dev>
References: <126439@nixpkgs.nixlore.dev> <126439.rc649571204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126439#discussion_r649596401
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/corectrl.nix b/nixos/modules/hardware/corectrl.nix
> @@ -0,0 +1,62 @@
> [...]
> +        type = types.str;
> +        default = "0xfffd7fff";
> +        example = "0xffffffff";
> +        description = ''
> +          The overdrive bit for amdgpu
> +          Default is 0xfffd7fff as it is less likely to cause flicker issues
> +          Set this to 0xfffd7fff TODO
> +          Set this to 0xffffffff TODO

I think 0xffffffff should be mentioned. like this
```
...
If some feature you need isn't enabled, set this to 0xffffffff.
```
