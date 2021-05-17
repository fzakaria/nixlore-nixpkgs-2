From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] remove libco-canonical
Date: Mon, 17 May 2021 21:06:20 +0000
Message-ID: <123139.rc633869223@nixpkgs.nixlore.dev>
In-Reply-To: <123139.rc633159308@nixpkgs.nixlore.dev>
References: <123139@nixpkgs.nixlore.dev> <123139.rc633159308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123139#discussion_r633869223
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15588,7 +15588,7 @@ in
>  
>    libclxclient = callPackage ../development/libraries/libclxclient  { };
>  
> -  libco-canonical = callPackage ../development/libraries/libco-canonical { };
> +  libco-canonical = throw "libco-canonical removed since 2021-05-16: Canonical deleted the repo, libco-canonical is not used anymore.";

Ah, TDIL. I wasn't aware of this convention. Thank you for letting me know. I updated the PR accordingly.
