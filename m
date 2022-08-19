From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 19 Aug 2022 12:04:13 +0000
Message-ID: <176557.rc950119680@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r950119680
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -0,0 +1,188 @@
> [...]
> +      default = ps: [ ];
> +    };
> +
> +    extraDriverArgs = mkOption {
> +      description = mdDoc ''
> +        Extra arguments to pass to the test driver.
> +
> +        The become part of [{option}`driver`](#opt-driver) via `wrapProgram`.

```suggestion
        They become part of [{option}`driver`](#opt-driver) via `wrapProgram`.
```
