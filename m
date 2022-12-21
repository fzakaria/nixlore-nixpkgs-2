From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Wed, 21 Dec 2022 12:50:03 +0000
Message-ID: <206742.rc1054354140@nixpkgs.nixlore.dev>
In-Reply-To: <206742.patch.f39abbc35004@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.patch.f39abbc35004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1054354140
X-GitHub-Login: ncfavier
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

Alignment is off
