From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kiwix: fix and update
Date: Sun, 28 Mar 2021 06:10:49 +0000
Message-ID: <117851.rc602837291@nixpkgs.nixlore.dev>
In-Reply-To: <117851.patch.8e304bd0e000@nixpkgs.nixlore.dev>
References: <117851@nixpkgs.nixlore.dev> <117851.patch.8e304bd0e000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117851#discussion_r602837291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zimlib/default.nix b/pkgs/development/libraries/zimlib/default.nix
> @@ -1,23 +1,56 @@
> [...]
> +  ];
> +
> +  doCheck = true;
>  
>    meta = with lib; {
>      description = "Library for reading and writing ZIM files";
>      homepage =  "https://www.openzim.org/wiki/Zimlib";
>      license = licenses.gpl2;

gpl2Only or gpl2Plus?
