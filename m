From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Wed, 02 Mar 2022 10:38:04 +0000
Message-ID: <137939.rc817562880@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc817559143@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc817559143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r817562880
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15921,6 +15921,7 @@ with pkgs;
>      boost173
>      boost174
>      boost175
> +    boost176

No, we don't need this. I don't have a preference here. Happy to stay with a gap between 1.75 and 1.77.
