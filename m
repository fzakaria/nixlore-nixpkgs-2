From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.opentelemetry: unified the source code
Date: Mon, 24 Jul 2023 21:16:13 +0000
Message-ID: <245210.rc1272764117@nixpkgs.nixlore.dev>
In-Reply-To: <245210.patch.8a6af9e876a1@nixpkgs.nixlore.dev>
References: <245210@nixpkgs.nixlore.dev> <245210.patch.8a6af9e876a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245210#discussion_r1272764117
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
> @@ -17,13 +17,15 @@ let
>      version = "1.18.0";
>      disabled = pythonOlder "3.7";
>  
> +    # to avoid breakage, every package in opentelemetry-python must inherit this version, src, and meta

It's not heriting src here, is it?
