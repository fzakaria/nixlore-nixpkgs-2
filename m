From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graudit: init at 3.4
Date: Mon, 01 Jan 2024 02:39:27 +0000
Message-ID: <196853.rc1438951982@nixpkgs.nixlore.dev>
In-Reply-To: <196853.patch.0f5b4e4fe986@nixpkgs.nixlore.dev>
References: <196853@nixpkgs.nixlore.dev> <196853.patch.0f5b4e4fe986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196853#discussion_r1438951982
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16864,6 +16864,8 @@ with pkgs;
>    gradle_7 = callPackage gradle-packages.gradle_7 { };
>    gradle = gradle_7;
>  
> +  graudit = callPackage ../development/tools/analysis/graudit { };

move to by-name hierarchy
