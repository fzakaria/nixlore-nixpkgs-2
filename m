From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Wed, 15 Jan 2025 15:42:27 +0000
Message-ID: <195231.rc1916880912@nixpkgs.nixlore.dev>
In-Reply-To: <195231.patch.e52cc49453a4@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev> <195231.patch.e52cc49453a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#discussion_r1916880912
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
> @@ -0,0 +1,119 @@
> +{
> +  lib,
> +  stdenv,
> +  makeWrapper,
> +  makeDesktopItem,
> +  callPackage,
> +  pnpm,

Most likely you need to change `pnpm` to `pnpm_9`. Since #371832, it points to `pnpm_10` instead of `pnpm_9`.
