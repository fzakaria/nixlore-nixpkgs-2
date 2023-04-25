From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.mkDerivation: New `intermediates` output
Date: Tue, 25 Apr 2023 10:01:32 +0000
Message-ID: <227985.rc1176292953@nixpkgs.nixlore.dev>
In-Reply-To: <227985.patch.77b857ffc9c5@nixpkgs.nixlore.dev>
References: <227985@nixpkgs.nixlore.dev> <227985.patch.77b857ffc9c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227985#discussion_r1176292953
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -534,6 +534,15 @@ with lib.maintainers; {
> [...]
>  
> +  mercury = {
> +    members = [
> +      _9999years
> +      Gabriella439
> +    ];
> +    scope = "mercury.com engineers working on Haskell.";
> +    shortName = "Mercury";

For consistency with the other company teams.

```suggestion
    scope = "Group registry for packages maintained by Mercury";
    shortName = "Mercury Employees";
```
