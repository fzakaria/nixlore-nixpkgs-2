From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak, nixos/riak: remove
Date: Wed, 22 Jun 2022 13:56:25 +0000
Message-ID: <178568.rc903780099@nixpkgs.nixlore.dev>
In-Reply-To: <178568.patch.f46a9b0fce63@nixpkgs.nixlore.dev>
References: <178568@nixpkgs.nixlore.dev> <178568.patch.f46a9b0fce63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178568#discussion_r903780099
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1217,6 +1217,7 @@ mapAliases ({
>    retroArchCores = throw "retroArchCores has been removed. Please use overrides instead, e.g.: `retroarch.override { cores = with libretro; [ ... ]; }`"; # Added 2021-11-19
>    retroshare06 = retroshare;
>    rfkill = throw "rfkill has been removed, as it's included in util-linux"; # Added 2020-08-23
> +  riak = throw "riak has been removed due to lack of maintainer to update the package" # Added 2022-06-22

```suggestion
  riak = throw "riak has been removed due to lack of maintainer to update the package"; # Added 2022-06-22
```
