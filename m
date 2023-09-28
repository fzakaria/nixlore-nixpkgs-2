From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comic-mandown: init at 1.5.0
Date: Thu, 28 Sep 2023 19:28:04 +0000
Message-ID: <245353.rc1340583720@nixpkgs.nixlore.dev>
In-Reply-To: <245353@nixpkgs.nixlore.dev>
References: <245353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245353#discussion_r1340583720
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4890,6 +4890,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  comic-mandown = callPackage ../tools/misc/comic-mandown { };

The package can then be moved to `pkgs/by-name`.
