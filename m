From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: lib/flake
Date: Wed, 28 Apr 2021 19:21:41 +0000
Message-ID: <119967.rc622471374@nixpkgs.nixlore.dev>
In-Reply-To: <119967.rc619688473@nixpkgs.nixlore.dev>
References: <119967@nixpkgs.nixlore.dev> <119967.rc619688473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119967#discussion_r622471374
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -3,14 +3,14 @@
>  {
>    description = "A collection of packages for the Nix package manager";
>  
> -  outputs = { self }:
> +  inputs.lib = "path:./lib";

Addressed again, Thanks!
