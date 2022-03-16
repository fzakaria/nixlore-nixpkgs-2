From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: support aarch64-linux
Date: Wed, 16 Mar 2022 00:46:58 +0000
Message-ID: <152277.rc827526952@nixpkgs.nixlore.dev>
In-Reply-To: <152277.patch.8e9625ac2215@nixpkgs.nixlore.dev>
References: <152277@nixpkgs.nixlore.dev> <152277.patch.8e9625ac2215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152277#discussion_r827526952
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -32,6 +32,7 @@ let
>      x86_64-linux = "linux-x86_64";
>      i686-linux = "linux-i686";
>      x86_64-darwin = "darwin-x86_64";
> +    aarch64-linux = "aarch64-linux";

Minor nitpick: Judging by the others, shouldn't it be `aarch64-linux = "linux-aarch64";`?
