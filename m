From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garamond-libre: init at 1.4
Date: Tue, 20 Dec 2022 07:35:34 +0000
Message-ID: <205899.rc1052990615@nixpkgs.nixlore.dev>
In-Reply-To: <205899.rc1052759697@nixpkgs.nixlore.dev>
References: <205899@nixpkgs.nixlore.dev> <205899.rc1052759697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205899#discussion_r1052990615
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/garamond-libre/default.nix b/pkgs/data/fonts/garamond-libre/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchzip }:
> +
> +let
> +  version = "1.4";
> +in fetchzip {
> +  pname = "garamond-libre";

Fixed!
