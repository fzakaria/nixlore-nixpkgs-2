From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beets: 1.4.9 -> unstable-2020-12-22
Date: Sun, 03 Jan 2021 07:14:08 +0000
Message-ID: <108275.rc550966929@nixpkgs.nixlore.dev>
In-Reply-To: <108275.patch.264f7981eefa@nixpkgs.nixlore.dev>
References: <108275@nixpkgs.nixlore.dev> <108275.patch.264f7981eefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108275#discussion_r550966929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -78,6 +78,7 @@ mapAliases ({
>    bittorrentSync = throw "bittorrentSync has been deprecated by resilio-sync."; # added 2019-06-03
>    bittorrentSync14 = throw "bittorrentSync14 has been deprecated by resilio-sync."; # added 2019-06-03
>    bittorrentSync20 = throw "bittorrentSync20 has been deprecated by resilio-sync."; # added 2019-06-03
> +  bs1770gain = throw "bs1770gain has been removed from nixpkgs, as it distributed hate speech."; # added 2021-01-02

```suggestion
  bs1770gain = throw "bs1770gain has been removed from nixpkgs."; # added 2021-01-02
```
Lets just leave it like this.
