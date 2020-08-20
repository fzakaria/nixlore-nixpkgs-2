From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Upgrade tensorflow (binary) to version 2.2.0
Date: Thu, 20 Aug 2020 01:11:36 +0000
Message-ID: <95736.rc473499801@nixpkgs.nixlore.dev>
In-Reply-To: <95736@nixpkgs.nixlore.dev>
References: <95736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95736#discussion_r473499801
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/2/default.nix b/pkgs/development/python-modules/tensorflow/2/default.nix
> @@ -72,7 +72,7 @@ let
>  
>    tfFeature = x: if x then "1" else "0";
>  
> -  version = "2.1.0";
> +  version = "2.2.0";

don't do this - this is for the source-based package
