From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btops: remove
Date: Sat, 04 Jun 2022 11:24:32 +0000
Message-ID: <175944.rc889519255@nixpkgs.nixlore.dev>
In-Reply-To: <175944.patch.c53e1cc67499@nixpkgs.nixlore.dev>
References: <175944@nixpkgs.nixlore.dev> <175944.patch.c53e1cc67499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175944#discussion_r889519255
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -128,6 +128,7 @@ mapAliases ({
>    brackets = throw "brackets has been removed, it was unmaintained and had open vulnerabilities"; # Added 2021-01-24
>    bridge_utils = throw "'bridge_utils' has been renamed to/replaced by 'bridge-utils'"; # Converted to throw 2022-02-22
>    bro = zeek; # Added 2019-09-29
> +  btops = throw "btops has been dropped due to the lack of maintanence from upstream since 2017"; # Added 2022-06-02

There is a little typo.

```suggestion
  btops = throw "btops has been dropped due to the lack of maintenance from upstream since 2017"; # Added 2022-06-02
```
