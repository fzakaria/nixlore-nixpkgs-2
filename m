From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] nheko: 0.9.1 -> 0.9.2
Date: Tue, 15 Mar 2022 05:06:00 +0000
Message-ID: <164101.rc826584505@nixpkgs.nixlore.dev>
In-Reply-To: <164101.rc826066385@nixpkgs.nixlore.dev>
References: <164101@nixpkgs.nixlore.dev> <164101.rc826066385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164101#discussion_r826584505
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -29,26 +30,37 @@
>  , libnice
>  }:
>  
> -mkDerivation rec {
> +let mtxclient_0_7 = mtxclient.overrideAttrs (old: rec {

hmm, I guess.
