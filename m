From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25-tools: init at 0.0.10-rc5
Date: Sun, 25 Dec 2022 17:53:45 +0000
Message-ID: <207585.rc1056982314@nixpkgs.nixlore.dev>
In-Reply-To: <207585.rc1056919341@nixpkgs.nixlore.dev>
References: <207585@nixpkgs.nixlore.dev> <207585.rc1056919341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207585#discussion_r1056982314
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27735,6 +27735,8 @@ with pkgs;
>  
>    avocode = callPackage ../applications/graphics/avocode {};
>  
> +  ax25-tools = callPackage ../applications/radio/ax25-tools {} ;

thanks!
