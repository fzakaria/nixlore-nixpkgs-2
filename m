From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Mon, 17 Oct 2022 05:26:23 +0000
Message-ID: <195416.rc996624514@nixpkgs.nixlore.dev>
In-Reply-To: <195416.patch.ab635cba7681@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev> <195416.patch.ab635cba7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#discussion_r996624514
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -53,31 +69,98 @@ in stdenv.mkDerivation rec {
> [...]
> +      NixOS provides.
> +
> +      To configure geoclue, you need to install the geoclue service and allow the `where-am-i`
> +      program mepo uses. To do that, on NixOS:
> +      ```nix
> +      services.geoclue2 = {
> +        enable = true;
> +        appConfig.where-a-i = {

There's a typo here:

```suggestion
        appConfig.where-am-i = {
```
