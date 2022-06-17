From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nixos/,}clickshare-csc1: remove (qt4)
Date: Fri, 17 Jun 2022 19:35:39 +0000
Message-ID: <177913.rc900455578@nixpkgs.nixlore.dev>
In-Reply-To: <177913.patch.bd86db18330c@nixpkgs.nixlore.dev>
References: <177913@nixpkgs.nixlore.dev> <177913.patch.bd86db18330c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177913#discussion_r900455578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -175,6 +175,7 @@ mapAliases ({
>    cipherscan = throw "cipherscan was removed from nixpkgs, as it was unmaintained"; # added 2021-12-11
>    citra = citra-nightly; # added 2022-05-17
>    ckb = throw "'ckb' has been renamed to/replaced by 'ckb-next'"; # Converted to throw 2022-02-22
> +  clickshare-csc1 = throw "'clickshare-csc1' has been removed as its dependency qt4 can no longer be maintained"; # Added 2022-06-16

```suggestion
  clickshare-csc1 = throw "'clickshare-csc1' has been removed as it requires qt4 which is being removed"; # Added 2022-06-16
```
