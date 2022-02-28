From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 28 Feb 2022 03:05:58 +0000
Message-ID: <162063.rc815551898@nixpkgs.nixlore.dev>
In-Reply-To: <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.patch.829c611b489f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r815551898
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/logrotate.nix b/nixos/tests/logrotate.nix
> @@ -6,31 +6,94 @@ import ./make-test-python.nix ({ pkgs, ...} : rec {
>      maintainers = [ martinetd ];
>    };
>  
> -  # default machine
> -  machine = { ... }: {
> +  nodes = {
> +    # default machine
> +    defMachine = { ... }: {

`defaultMachine` would be clearer and needs no comment.
