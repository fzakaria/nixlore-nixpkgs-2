From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-autoconfig: init module
Date: Thu, 01 Sep 2022 16:38:16 +0000
Message-ID: <184973.rc960878948@nixpkgs.nixlore.dev>
In-Reply-To: <184973.rc950684366@nixpkgs.nixlore.dev>
References: <184973@nixpkgs.nixlore.dev> <184973.rc950684366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184973#discussion_r960878948
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/go-autoconfig/add_gosum.patch b/pkgs/servers/go-autoconfig/add_gosum.patch
> @@ -0,0 +1,76 @@
> +diff --git a/go.mod b/go.mod
> +index 72f479d..4fc2c09 100644
> +--- a/go.mod
> ++++ b/go.mod
> +@@ -1,13 +1,23 @@
> + module go-autoconfig
> + 
> ++go 1.17

I updated the package and it is now using go 1.18. If this is still to old or EOL I could request a update upstream
