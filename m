From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Thu, 01 Jun 2023 10:06:49 +0000
Message-ID: <234428.rc1212914233@nixpkgs.nixlore.dev>
In-Reply-To: <234428.patch.f29a714fa632@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.patch.f29a714fa632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1212914233
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40728,4 +40728,6 @@ with pkgs;
>    reindeer = callPackage ../development/tools/reindeer { };
>  
>    charasay = callPackage ../tools/misc/charasay { };
> +
> +  please-cli = callPackage ../applications/misc/please-cli { };

Keep the file roughly alphabetically sorted.
