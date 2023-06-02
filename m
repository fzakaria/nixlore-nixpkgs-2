From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Fri, 02 Jun 2023 08:38:04 +0000
Message-ID: <234428.rc1214092285@nixpkgs.nixlore.dev>
In-Reply-To: <234428.rc1213289252@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.rc1213289252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1214092285
X-GitHub-Login: SuperSandro2000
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

> I guess we can consider this as resolved.

No, this was not resolved.

The directory is fine but new entries should not be appended because if everyone would do that we would have constant merge conflicts.
