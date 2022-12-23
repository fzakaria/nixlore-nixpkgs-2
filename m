From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Fri, 23 Dec 2022 19:48:51 +0000
Message-ID: <206742.rc1056625163@nixpkgs.nixlore.dev>
In-Reply-To: <206742.rc1054354140@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.rc1054354140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1056625163
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -103,6 +103,8 @@ let
>  
>  , checkInputs                 ? []
>  , installCheckInputs          ? []
> +, nativeCheckInputs                 ? []
> +, nativeInstallCheckInputs          ? []

fixed
