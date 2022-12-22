From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: Add more options to mkPackageOption
Date: Thu, 22 Dec 2022 17:46:25 +0000
Message-ID: <161084.rc1055703892@nixpkgs.nixlore.dev>
In-Reply-To: <161084.patch.6c13fc3a8fce@nixpkgs.nixlore.dev>
References: <161084@nixpkgs.nixlore.dev> <161084.patch.6c13fc3a8fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161084#discussion_r1055703892
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-declarations.section.md b/nixos/doc/manual/development/option-declarations.section.md
> @@ -131,6 +136,20 @@ lib.mkOption {
> [...]
>  
> +::: {#ex-options-declarations-util-mkPackageOption-extraDescription .example}
> +```nix
> +mkPackageOption pkgs [ "python39Packages" "pytorch" ] {
> +  extraDescription = "This is an example and doesn't actually do anything.";
> +}
> +# is like
> +lib.mkOptions {

```suggestion
lib.mkOption {
```
