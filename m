From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.ini: Introduce `listToValue` argument
Date: Tue, 04 May 2021 07:33:25 +0000
Message-ID: <121613.rc625567312@nixpkgs.nixlore.dev>
In-Reply-To: <121613.patch.b1c0af02e3e8@nixpkgs.nixlore.dev>
References: <121613@nixpkgs.nixlore.dev> <121613.patch.b1c0af02e3e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121613#discussion_r625567312
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -72,14 +81,27 @@ rec {
>        iniAtom =
>          if listsAsDuplicateKeys then
>            coercedTo singleIniAtom lib.singleton (listOf singleIniAtom) // {
> -            description = singleIniAtom.description + " or a list of them for duplicate keys";
> +            description = singleIniAtom.description + " or a list of them";

```suggestion
            description = singleIniAtom.description + " or a list of them for duplicate keys";
```
