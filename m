From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli: fix build
Date: Mon, 28 Aug 2023 12:39:50 +0000
Message-ID: <251560.rc1307371990@nixpkgs.nixlore.dev>
In-Reply-To: <251560.rc1306570172@nixpkgs.nixlore.dev>
References: <251560@nixpkgs.nixlore.dev> <251560.rc1306570172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251560#discussion_r1307371990
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix b/pkgs/development/python-modules/azure-mgmt-appcontainers/default.nix
> @@ -5,6 +5,7 @@
>  , azure-common
>  , azure-mgmt-core
>  , isodate
> +, msrest

Fixed by adding `msrest` to specific packages in the overrides instead of the global packages.
