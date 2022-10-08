From: "prtzl" <prtzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sml: init at 24d762d
Date: Sat, 08 Oct 2022 21:22:57 +0000
Message-ID: <194815.rc990697041@nixpkgs.nixlore.dev>
In-Reply-To: <194815.rc990693639@nixpkgs.nixlore.dev>
References: <194815@nixpkgs.nixlore.dev> <194815.rc990693639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194815#discussion_r990697041
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11216,6 +11216,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Cocoa;
>    };
>  
> +  sml = callPackage ../development/libraries/boost-ext/sml {};

I agree. I like `boost-sml` since there is a chance it will be accepted into boost and there would  be no need to change the name.
