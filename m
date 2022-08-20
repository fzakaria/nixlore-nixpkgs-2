From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-autoconfig: init module
Date: Sat, 20 Aug 2022 11:19:50 +0000
Message-ID: <184973.rc950684366@nixpkgs.nixlore.dev>
In-Reply-To: <184973.r1079513535@nixpkgs.nixlore.dev>
References: <184973@nixpkgs.nixlore.dev> <184973.r1079513535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184973#discussion_r950684366
X-GitHub-Login: pennae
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

go 1.17 is EOL
