From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ytmdl: init at 2021.05.26
Date: Wed, 16 Jun 2021 16:40:51 +0000
Message-ID: <127000.rc652863543@nixpkgs.nixlore.dev>
In-Reply-To: <127000.patch.484e29479e90@nixpkgs.nixlore.dev>
References: <127000@nixpkgs.nixlore.dev> <127000.patch.484e29479e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127000#discussion_r652863543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9198,6 +9206,8 @@ in {
>      phantomjsSupport = false;
>    };
>  
> +  youtube_search = callPackage ../development/python-modules/youtube_search { };

```suggestion
  youtube-search = callPackage ../development/python-modules/youtube-search { };
```
