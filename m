From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskspooler: remove due to replication of ts
Date: Sat, 12 Aug 2023 04:17:25 +0000
Message-ID: <154288.rc1292052043@nixpkgs.nixlore.dev>
In-Reply-To: <154288.patch.6b24a8475269@nixpkgs.nixlore.dev>
References: <154288@nixpkgs.nixlore.dev> <154288.patch.6b24a8475269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154288#discussion_r1292052043
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1611,6 +1611,7 @@ mapAliases ({
>  
>    tahoelafs = throw "'tahoelafs' has been renamed to/replaced by 'tahoe-lafs'"; # Converted to throw 2022-02-22
>    tangogps = foxtrotgps; # Added 2020-01-26
> +  taskspooler = ts;

```suggestion
  taskspooler = ts; # Added 2023-06-06
```
