From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Wed, 02 Mar 2022 13:07:24 +0000
Message-ID: <137939.rc817672664@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc817559143@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc817559143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r817672664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15921,6 +15921,7 @@ with pkgs;
>      boost173
>      boost174
>      boost175
> +    boost176

Ideally most of those versions wouldn't be needed and we could drop a lot of them.
