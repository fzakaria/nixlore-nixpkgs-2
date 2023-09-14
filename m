From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexbinhex: init at 1.1
Date: Thu, 14 Sep 2023 11:13:23 +0000
Message-ID: <245844.rc1325792162@nixpkgs.nixlore.dev>
In-Reply-To: <245844.rc1325603356@nixpkgs.nixlore.dev>
References: <245844@nixpkgs.nixlore.dev> <245844.rc1325603356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245844#discussion_r1325792162
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8900,6 +8900,8 @@ with pkgs;
>  
>    hex = callPackage ../tools/misc/hex { };
>  
> +  hexbinhex = callPackage ../tools/misc/hexbinhex { };

I have changed it similar to the mentioned PR.
