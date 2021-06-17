From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angrcli: init at 1.1.1
Date: Thu, 17 Jun 2021 15:29:50 +0000
Message-ID: <126515.rc653678727@nixpkgs.nixlore.dev>
In-Reply-To: <126515.rc649431291@nixpkgs.nixlore.dev>
References: <126515@nixpkgs.nixlore.dev> <126515.rc649431291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126515#discussion_r653678727
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -407,6 +407,8 @@ in {
>  
>    angr = callPackage ../development/python-modules/angr { };
>  
> +  angrcli = callPackage ../development/python-modules/angrcli { };

Thanks, change.
