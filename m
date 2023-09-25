From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: rename from tor-browser-bundle-bin
Date: Mon, 25 Sep 2023 23:43:47 +0000
Message-ID: <256941.rc1336482215@nixpkgs.nixlore.dev>
In-Reply-To: <256941.patch.2ef30b978859@nixpkgs.nixlore.dev>
References: <256941@nixpkgs.nixlore.dev> <256941.patch.2ef30b978859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256941#discussion_r1336482215
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1793,6 +1793,7 @@ mapAliases ({
>    tomcat8 = throw "tomcat8 has been removed from nixpkgs as it has reached end of life"; # Added 2021-06-16
>    tomcat85 = throw "tomcat85 has been removed from nixpkgs as it has reached end of life"; # Added 2020-03-11
>    tor-arm = throw "tor-arm has been removed from nixpkgs as the upstream project has been abandoned"; # Added 2022-01-01
> +  tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
>    torbrowser = throw "'torbrowser' has been renamed to/replaced by 'tor-browser-bundle-bin'"; # Converted to throw 2022-02-22

```suggestion
  torbrowser = throw "'torbrowser' has been renamed to/replaced by 'tor-browser'"; # Converted to throw 2022-02-22
```

Similarly further down in this file for `tor-browser-bundle` and `tor-browser-unwrapped`, let the error message hint to use `tor-browser` instead of `tor-browser-bundle-bin`.
