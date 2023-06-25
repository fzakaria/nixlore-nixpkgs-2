From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sequoia: 0.28.0 -> 0.30.1
Date: Sun, 25 Jun 2023 15:43:36 +0000
Message-ID: <237698.rc1241224875@nixpkgs.nixlore.dev>
In-Reply-To: <237698.rc1240949527@nixpkgs.nixlore.dev>
References: <237698@nixpkgs.nixlore.dev> <237698.rc1240949527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237698#discussion_r1241224875
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
> @@ -1,81 +1,38 @@
> [...]
> -, pythonSupport ? true
> -, pythonPackages ? null
>  }:
>  
> -assert pythonSupport -> pythonPackages != null;
> -
>  rustPlatform.buildRustPackage rec {
>    pname = "sequoia";

Looking at Repology, it seems like other distributions are adopting `sequoia-sq`:

- https://repology.org/project/sequoia-sq/versions
- https://repology.org/project/sq/versions
- https://repology.org/project/sequoia/versions

I think it would be nice to align with them
