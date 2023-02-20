From: "matthew-levan" <matthew-levan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: remove old urbit; init at 1.20
Date: Mon, 20 Feb 2023 19:22:27 +0000
Message-ID: <216731.rc1112270862@nixpkgs.nixlore.dev>
In-Reply-To: <216731.rc1112182590@nixpkgs.nixlore.dev>
References: <216731@nixpkgs.nixlore.dev> <216731.rc1112182590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216731#discussion_r1112270862
X-GitHub-Login: matthew-levan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2551,6 +2551,8 @@ with pkgs;
>  
>    iqueue = callPackage ../development/libraries/iqueue { };
>  
> +  vere = callPackage ../misc/vere { };

BTW, `urbit/urbit` is Urbit OS (i.e., Arvo). `urbit/vere` is a runtime implementation (i.e., the Nock interpreter running between Unix and Arvo).
