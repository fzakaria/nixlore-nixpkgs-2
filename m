From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: rename from tor-browser-bundle-bin
Date: Tue, 26 Sep 2023 08:32:34 +0000
Message-ID: <256941.rc1336835015@nixpkgs.nixlore.dev>
In-Reply-To: <256941.rc1336482215@nixpkgs.nixlore.dev>
References: <256941@nixpkgs.nixlore.dev> <256941.rc1336482215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256941#discussion_r1336835015
X-GitHub-Login: felschr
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

Good point.
