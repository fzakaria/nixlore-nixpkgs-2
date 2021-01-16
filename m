From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.*: add meta
Date: Sat, 16 Jan 2021 17:55:09 +0000
Message-ID: <109553.rc558983669@nixpkgs.nixlore.dev>
In-Reply-To: <109553.patch.ccdf2b2be676@nixpkgs.nixlore.dev>
References: <109553@nixpkgs.nixlore.dev> <109553.patch.ccdf2b2be676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109553#discussion_r558983669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -31,6 +36,11 @@ let
>              */
>              elm-format = justStaticExecutables (overrideCabal (self.callPackage ./packages/elm-format.nix {}) (drv: {
>                jailbreak = true;
> +
> +              description = "elm-format formats Elm source code according to a standard set of rules based on the official Elm Style Guide";
> +              homepage = "https://github.com/avh4/elm-format";
> +              license = licenses.bsd3;
> +              maintainers = [ maintainers.avh4 maintainers.turbomack ];

```suggestion
              maintainers = with maintainers; [ avh4 turbomack ];
```
