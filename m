From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Mon, 23 Jan 2023 21:30:16 +0000
Message-ID: <208623.rc1084580047@nixpkgs.nixlore.dev>
In-Reply-To: <208623.rc1083558001@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev> <208623.rc1083558001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#discussion_r1084580047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -1,25 +1,66 @@
> [...]
> +, sqliteSupport ? true
> +}:
>  
> -gitea.overrideAttrs (old: rec {
> +buildGoPackage rec {
>    pname = "forgejo";
> -  version = "1.18.0-rc1-1";
> +  version = "1.18.2-0";

The dash one is sometimes used, so we keep it https://codeberg.org/forgejo/-/packages/container/forgejo/1.18.2-1
