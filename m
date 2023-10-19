From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: init at 0.13.0-2
Date: Thu, 19 Oct 2023 00:19:03 +0000
Message-ID: <259753.rc1364717585@nixpkgs.nixlore.dev>
In-Reply-To: <259753@nixpkgs.nixlore.dev>
References: <259753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259753#discussion_r1364717585
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24458,6 +24458,8 @@ with pkgs;
>  
>    onedrive = callPackage ../applications/networking/sync/onedrive { };
>  
> +  onedriver = callPackage ../applications/networking/onedriver { };

Please move the package to `pkgs/by-name/on/onedriver/package.nix` and remove this line, thanks.
