From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-codeblocks: init at 0.16.1
Date: Fri, 21 Apr 2023 03:21:36 +0000
Message-ID: <227266.rc1173264406@nixpkgs.nixlore.dev>
In-Reply-To: <227266.patch.ab63a0bd1b0c@nixpkgs.nixlore.dev>
References: <227266@nixpkgs.nixlore.dev> <227266.patch.ab63a0bd1b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227266#discussion_r1173264406
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7512,6 +7512,8 @@ self: super: with self; {
>  
>    pytest-mockito = callPackage ../development/python-modules/pytest-mockito { };
>  
> +  pytest-codeblocks = callPackage ../development/python-modules/pytest-codeblocks { };

A more appropriate location may be around line 9300.
