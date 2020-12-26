From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aucdtect: remove
Date: Sat, 26 Dec 2020 11:42:50 +0000
Message-ID: <107611.rc548974333@nixpkgs.nixlore.dev>
In-Reply-To: <107611.patch.7151b858a2b6@nixpkgs.nixlore.dev>
References: <107611@nixpkgs.nixlore.dev> <107611.patch.7151b858a2b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107611#discussion_r548974333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -61,6 +61,7 @@ mapAliases ({
>    asterisk_15 = throw "asterisk_15: Asterisk 15 is end of life and has been removed."; # added 2020-10-07
>    at_spi2_atk = at-spi2-atk; # added 2018-02-25
>    at_spi2_core = at-spi2-core; # added 2018-02-25
> +  aucdtect = throw "aucdtect: Upstream no longer provide download urls."; # added 2020-12-26

```suggestion
  aucdtect = throw "aucdtect: Upstream no longer provides download urls."; # added 2020-12-26
```
