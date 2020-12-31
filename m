From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] akonadi: add missing kaccounts deps
Date: Thu, 31 Dec 2020 00:33:22 +0000
Message-ID: <107948.rc550364807@nixpkgs.nixlore.dev>
In-Reply-To: <107948.rc550313248@nixpkgs.nixlore.dev>
References: <107948@nixpkgs.nixlore.dev> <107948.rc550313248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107948#discussion_r550364807
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15680,7 +15680,7 @@ in
>  
>      ### LIBRARIES
>  
> -    accounts-qt = callPackage ../development/libraries/accounts-qt { };
> +    accounts-qt = libsForQt5.callPackage ../development/libraries/accounts-qt { };

Applied in 73779ab8d4bf97c775d84d9511944c43fd053e1a
