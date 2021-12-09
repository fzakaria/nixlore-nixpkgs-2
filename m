From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unused bindings
Date: Thu, 09 Dec 2021 18:44:27 +0000
Message-ID: <149892.rc766060952@nixpkgs.nixlore.dev>
In-Reply-To: <149892.r828059891@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev> <149892.r828059891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892#discussion_r766060952
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -71,8 +71,7 @@ let
>    # [*Adjust Build Options*](https://github.com/pytorch/pytorch/tree/v1.2.0#adjust-build-options-optional)
>    # instructions. This will also add more flexibility around configurations
>    # (allowing FBGEMM to be built in pytorch-1.1), and may future proof this
> -  # derivation.
> -  brokenArchs = [ "3.0" ]; # this variable is only used as documentation.

> this variable is only used as documentation
