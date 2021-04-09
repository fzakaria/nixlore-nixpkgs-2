From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geonkick: 2.6.1 -> 2.8.0
Date: Fri, 09 Apr 2021 20:55:23 +0000
Message-ID: <118927.rc610900005@nixpkgs.nixlore.dev>
In-Reply-To: <118927.patch.a9d4ba38b418@nixpkgs.nixlore.dev>
References: <118927@nixpkgs.nixlore.dev> <118927.patch.a9d4ba38b418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118927#discussion_r610900005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17107,8 +17107,6 @@ in
>  
>    randomx = callPackage ../development/libraries/randomx { };
>  
> -  redkite = callPackage ../development/libraries/redkite { };

Please add an alias to aliases.nix.
