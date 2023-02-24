From: "UnsolvedCypher" <UnsolvedCypher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.plugin-git: init at 0.1
Date: Fri, 24 Feb 2023 01:02:35 +0000
Message-ID: <217425.rc1116401048@nixpkgs.nixlore.dev>
In-Reply-To: <217425.rc1113364661@nixpkgs.nixlore.dev>
References: <217425@nixpkgs.nixlore.dev> <217425.rc1113364661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217425#discussion_r1116401048
X-GitHub-Login: UnsolvedCypher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
> @@ -32,6 +32,8 @@ lib.makeScope newScope (self: with self; {
>  
>    pisces = callPackage ./pisces.nix { };
>  
> +  plugin-git = callPackage ./plugin-git.nix { };

Good catch, sorry about that. I've added it in
