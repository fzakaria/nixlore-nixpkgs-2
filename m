From: "john-shaffer" <john-shaffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srvc: init at 0.6.0
Date: Thu, 13 Oct 2022 15:14:31 +0000
Message-ID: <195695.rc994783823@nixpkgs.nixlore.dev>
In-Reply-To: <195695.rc994076100@nixpkgs.nixlore.dev>
References: <195695@nixpkgs.nixlore.dev> <195695.rc994076100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195695#discussion_r994783823
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4758,6 +4758,8 @@ with pkgs;
>  
>    spacevim = callPackage ../applications/editors/spacevim { };
>  
> +  srvc = callPackage ../development/tools/srvc { };

Moved thither, thanks
