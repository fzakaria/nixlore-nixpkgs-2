From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: 7.0.2 -> 7.1.1
Date: Mon, 02 Oct 2023 03:48:17 +0000
Message-ID: <258470.rc1342260924@nixpkgs.nixlore.dev>
In-Reply-To: <258470.patch.b352bcbaceb1@nixpkgs.nixlore.dev>
References: <258470@nixpkgs.nixlore.dev> <258470.patch.b352bcbaceb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258470#discussion_r1342260924
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -95,13 +95,13 @@ assert (lib.assertMsg (oot.enable || ootMq.enable) "At least one of 'oot.enable'
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "harbourmasters";
>      repo = "shipwright";
> -    rev = version;
> -    hash = "sha256-2VCcczGWSvp6hk8FTA1/T1E1KkrrvWyOdkEw8eiYYnY=";
> +    rev = "7.1.1";
> +    hash = "sha256-zgxJj65wKsQWvVxeCspyHG9YqoYqZxd6GrYptOA8Byk=";

This should be `version`, no reason to hardcode it
