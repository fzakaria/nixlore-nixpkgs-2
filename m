From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect-head: init at 2021-05-05
Date: Sun, 16 May 2021 17:12:10 +0000
Message-ID: <122617.rc633114683@nixpkgs.nixlore.dev>
In-Reply-To: <122617.rc631170966@nixpkgs.nixlore.dev>
References: <122617@nixpkgs.nixlore.dev> <122617.rc631170966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122617#discussion_r633114683
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9278,6 +9278,11 @@ in
>      openssl = null;
>    };
>  
> +  openconnect_head = callPackage ../tools/networking/openconnect {
> +    head = true;
> +    openssl = null;

Doing so would probably break the build, see the lines above.
