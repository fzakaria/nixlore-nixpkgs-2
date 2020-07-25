From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SL1ToPhoton: init at 0.1.3
Date: Sat, 25 Jul 2020 01:33:19 +0000
Message-ID: <93792.rc460347896@nixpkgs.nixlore.dev>
In-Reply-To: <93792.rc460342730@nixpkgs.nixlore.dev>
References: <93792@nixpkgs.nixlore.dev> <93792.rc460342730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93792#discussion_r460347896
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3060,6 +3060,9 @@ in
>  
>    doom-bcc = callPackage ../games/zdoom/bcc-git.nix { };
>  
> +  # syntax warnings on 3.8

Not really — they produce SyntaxWarnings in log, and that's plain bad ux.
Also, several other derivations are downgrading python versions due to that. 

I will PR them a fix later
