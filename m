From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:30:37 +0000
Message-ID: <177272.rc979076395@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979076395
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -211,6 +243,71 @@ let
> [...]
> +      builtins.toString
> +    ]} more warning(s) which are already ignored.
> +
> +    You can install it anyway by allowing this package, using the
> +    following methods:
> +
> +    a) To temporarily ignore all warnings, you can use an environment
> +      variable for a single invocation of the nix tools:

```suggestion
      variable for a single invocation of nix:
```

Not sure what "nix tools" would mean.
