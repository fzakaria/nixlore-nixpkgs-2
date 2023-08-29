From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-glob: use buildNpmPackage
Date: Tue, 29 Aug 2023 07:53:11 +0000
Message-ID: <250077.rc1308368570@nixpkgs.nixlore.dev>
In-Reply-To: <250077.r1599738157@nixpkgs.nixlore.dev>
References: <250077@nixpkgs.nixlore.dev> <250077.r1599738157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250077#discussion_r1308368570
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/glob/default.nix b/pkgs/tools/misc/glob/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  npmDepsHash = "sha256-78oODw+CBCk5JRJbDqLqVmzTVImP7Z7o6jRIimDxZDQ=";
> +
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    changelog = "https://github.com/isaacs/node-glob/blob/${src.rev}/changelog.md";
> +    description = "The most correct and second fastest glob implementation in JavaScript";

This reads more like a slogan than a description. Maybe simply "Glob implementation in JavaScript"
