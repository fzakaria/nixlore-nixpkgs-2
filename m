From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Remove some dead packages
Date: Sun, 06 Feb 2022 23:12:03 +0000
Message-ID: <158412.rc800246675@nixpkgs.nixlore.dev>
In-Reply-To: <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
References: <158412@nixpkgs.nixlore.dev> <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158412#discussion_r800246675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -373,6 +376,7 @@ mapAliases ({
>    google-musicmanager = throw "google-musicmanager has been removed because Google Play Music was discontinued"; # added 2021-03-07
>    googleAuthenticator = google-authenticator; # added 2016-10-16
>    googleearth = throw "the non-pro version of Google Earth was removed because it was discontinued and downloading it isn't possible anymore"; # added 2022-01-22
> +  gpgstats = throw "gpgstats has been removed: upstream is gone"; # added 2022-02-06

```suggestion
  gpgstats = throw "gpgstats has been removed because upstream is gone"; # added 2022-02-06
```
