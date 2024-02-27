From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Keyoxide web
Date: Tue, 27 Feb 2024 10:59:30 +0000
Message-ID: <200941.rc1504042873@nixpkgs.nixlore.dev>
In-Reply-To: <200941.patch.013343f4be70@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev> <200941.patch.013343f4be70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941#discussion_r1504042873
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28341,6 +28341,8 @@ with pkgs;
>  
>    kerbrute = callPackage ../tools/security/kerbrute { };
>  
> +  keyoxide-web = callPackage ../servers/web-apps/keyoxide-web { };
> +

This can be dropped if the package is moved to `pkgs/by-name`
