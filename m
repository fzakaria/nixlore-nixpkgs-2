From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.*: unbreak glirc/matterhorn/QuickCheck/etc
Date: Fri, 27 Nov 2020 01:27:43 +0000
Message-ID: <104770.rc531305892@nixpkgs.nixlore.dev>
In-Reply-To: <104770.patch.aab87b16c0d4@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev> <104770.patch.aab87b16c0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770#discussion_r531305892
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2694,6 +2694,15 @@ package-maintainers:
> [...]
> +    - config-value
> +    - glirc
> +    - irc-core
> +    - matterhorn
> +    - mattermost-api
> +    - mattermost-api-qc
> +    - QuickCheck_2_14_2
> +    - random_1_2_0

This PR looks good, although since these packages will probably get updated at some point, I'm not sure if it would be okay to keep them here.

I'll remove them just to be safe.

```suggestion
```
