From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odpdown: remove
Date: Mon, 25 Apr 2022 19:37:00 +0000
Message-ID: <170262.rc857964150@nixpkgs.nixlore.dev>
In-Reply-To: <170262.patch.c62e601ac83b@nixpkgs.nixlore.dev>
References: <170262@nixpkgs.nixlore.dev> <170262.patch.c62e601ac83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170262#discussion_r857964150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -879,6 +879,7 @@ mapAliases ({
>    oauth2_proxy = oauth2-proxy; # Added 2021-04-18
>    octoprint-plugins = throw "octoprint-plugins are now part of the octoprint.python.pkgs package set"; # Added 2021-01-24
>    ocz-ssd-guru = throw "ocz-ssd-guru has been removed due to there being no source available"; # Added 2021-07-12
> +  odpdown = throw "odpdown has been removed: failed to add python3 support"; # Added 2022-04-25

```suggestion
  odpdown = throw "odpdown has been removed because it lacks python3 support"; # Added 2022-04-25
```
