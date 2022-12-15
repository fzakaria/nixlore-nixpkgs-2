From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] russ: init at unstable-2022-11-19
Date: Thu, 15 Dec 2022 03:39:29 +0000
Message-ID: <205478.rc1049185034@nixpkgs.nixlore.dev>
In-Reply-To: <205478.rc1048949528@nixpkgs.nixlore.dev>
References: <205478@nixpkgs.nixlore.dev> <205478.rc1048949528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205478#discussion_r1049185034
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11324,6 +11324,11 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  russ = callPackage ../applications/networking/feedreaders/russ {
> +    inherit (xorg) libxcb;

Funny, because I just changed it to match the surrounding packages in `all-packages.nix`.
