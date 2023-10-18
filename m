From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synthesia: init at 10.9
Date: Wed, 18 Oct 2023 12:57:59 +0000
Message-ID: <245088.rc1363837132@nixpkgs.nixlore.dev>
In-Reply-To: <245088@nixpkgs.nixlore.dev>
References: <245088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245088#discussion_r1363837132
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6165,6 +6165,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) AppKit Security;
>    };
>  
> +  synthesia = callPackage ../games/synthesia { };

Please move the package to `pkgs/by-name/sy/synthesia/package.nix` and remove this line, thanks!
