From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:41:32 +0000
Message-ID: <177272.rc979081165@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979081165
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -211,6 +243,71 @@ let
> [...]
> +
> +    a) To temporarily ignore all warnings, you can use an environment
> +      variable for a single invocation of the nix tools:
> +
> +        $ export NIXPKGS_IGNORE_WARNINGS=1
> +        ${flakeNote}
> +    b) For `nixos-rebuild` you can add ‘${lib.getName attrs}’ to
> +      `nixpkgs.config.ignoreWarningsPackages` in the configuration.nix,

```suggestion
      `nixpkgs.config.ignoreWarningsPackages` inside configuration.nix,
```
