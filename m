From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Mon, 23 Jan 2023 21:34:34 +0000
Message-ID: <208623.rc1084584845@nixpkgs.nixlore.dev>
In-Reply-To: <208623.rc1083558001@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev> <208623.rc1083558001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#discussion_r1084584845
X-GitHub-Login: emilylange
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

Yeah, just for future reference, the versioning is explained in
https://codeberg.org/forgejo/forgejo/src/branch/forgejo/CONTRIBUTING/RELEASE.md#release-numbering [[permalink](https://codeberg.org/forgejo/forgejo/src/commit/0db7131d5bd07a2c8b7874457998551fd601c6c4/CONTRIBUTING/RELEASE.md#release-numbering)]
