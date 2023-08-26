From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azmq: init at unstable-2023-03-23
Date: Sat, 26 Aug 2023 18:07:09 +0000
Message-ID: <250002.rc1306501430@nixpkgs.nixlore.dev>
In-Reply-To: <250002.patch.64a96d226041@nixpkgs.nixlore.dev>
References: <250002@nixpkgs.nixlore.dev> <250002.patch.64a96d226041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250002#discussion_r1306501430
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3294,6 +3294,8 @@ with pkgs;
>  
>    iam-policy-json-to-terraform = callPackage ../tools/misc/iam-policy-json-to-terraform { };
>  
> +  azmq = callPackage ../development/libraries/azmq { };

This would be better placed near `asio`, so currently below `ayatana-webmail`.
