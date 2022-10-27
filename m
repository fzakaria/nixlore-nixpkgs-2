From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-font: 2017-03-30 -> 2.010
Date: Thu, 27 Oct 2022 10:39:34 +0000
Message-ID: <196705.rc1006703655@nixpkgs.nixlore.dev>
In-Reply-To: <196705.patch.a589016c5fcb@nixpkgs.nixlore.dev>
References: <196705@nixpkgs.nixlore.dev> <196705.patch.a589016c5fcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196705#discussion_r1006703655
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/go-font/default.nix b/pkgs/data/fonts/go-font/default.nix
> @@ -1,11 +1,11 @@
>  { lib, fetchgit }:
>  
>  let
> -  version = "2017-03-30";
> +  version = "2022-06-17";

Shouldn't the version be 2.010 now? See https://go.googlesource.com/image/+/41969df76e82aeec85fa3821b1e24955ea993001
