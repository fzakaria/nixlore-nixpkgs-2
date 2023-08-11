From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {lcrq,librecast,lcsync}: init at {0.1.0, 0.7-RC3, 0.2.1}
Date: Fri, 11 Aug 2023 13:06:44 +0000
Message-ID: <248437.rc1291317854@nixpkgs.nixlore.dev>
In-Reply-To: <248437.patch.a7aed5b8abe2@nixpkgs.nixlore.dev>
References: <248437@nixpkgs.nixlore.dev> <248437.patch.a7aed5b8abe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248437#discussion_r1291317854
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/lcsync/default.nix b/pkgs/applications/networking/sync/lcsync/default.nix
> @@ -0,0 +1,34 @@
> +{
> +  stdenv,
> +  pkgs,
> +  fetchFromGitea,
> +  lcrq,
> +  librecast,
> +  lib,
> +  ...

Remove this
