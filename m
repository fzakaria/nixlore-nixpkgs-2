From: "kevingriffin" <kevingriffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babelfish: init at 0.1.3
Date: Mon, 11 Jan 2021 01:44:56 +0000
Message-ID: <108946.rc554656677@nixpkgs.nixlore.dev>
In-Reply-To: <108946.rc554590968@nixpkgs.nixlore.dev>
References: <108946@nixpkgs.nixlore.dev> <108946.rc554590968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108946#discussion_r554656677
X-GitHub-Login: kevingriffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
> @@ -2,6 +2,8 @@
>  
>  lib.makeScope newScope (self: with self; {
>  
> +  babelfish = callPackage ./babelfish.nix { };

What would you recommend for the path of the package? `pkgs/shells/fish/babelfish.nix` or something else? `pkgs/tools/misc/` or similar?
