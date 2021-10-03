From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Sun, 03 Oct 2021 12:18:02 +0000
Message-ID: <140364.rc720820012@nixpkgs.nixlore.dev>
In-Reply-To: <140364@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r720820012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/semeru-bin/jdk11-linux.nix b/pkgs/development/compilers/semeru-bin/jdk11-linux.nix
> @@ -0,0 +1,7 @@
> +let
> +  sources = builtins.fromJSON (builtins.readFile ./sources.json);

Use lib.importJSON
