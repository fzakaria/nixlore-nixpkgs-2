From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typora: remove
Date: Sat, 11 Sep 2021 19:42:15 +0000
Message-ID: <137425.rc706661649@nixpkgs.nixlore.dev>
In-Reply-To: <137425.patch.f50e55afdc54@nixpkgs.nixlore.dev>
References: <137425@nixpkgs.nixlore.dev> <137425.patch.f50e55afdc54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137425#discussion_r706661649
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -913,7 +913,8 @@ mapAliases ({
>    truecrypt = veracrypt; # added 2018-10-24
>    tshark = wireshark-cli; # added 2018-04-25
>    tuijam = throw "tuijam has been removed because Google Play Music was discontinued"; # added 2021-03-07
> -  turbo-geth = throw "turbo-geth has been renamed to erigon"; # added 20201-08-08
> +  turbo-geth = throw "turbo-geth has been renamed to erigon"; # added 2021-08-08
> +  typora = throw "typora has been removed as it cannot be updated because newer versions use an anti-user encryption and refuse to start"; # added 2021-09-11

The phrasing here is a little awkward.

```suggestion
  typora = throw "Newer versions of typora use anti-user encryption and refuse to start. As such it has been removed."; # added 2021-09-11
```
