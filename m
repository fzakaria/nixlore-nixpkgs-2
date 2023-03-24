From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.10 -> 17.2.5
Date: Fri, 24 Mar 2023 13:56:14 +0000
Message-ID: <219493.rc1147615047@nixpkgs.nixlore.dev>
In-Reply-To: <219493.patch.deb1d7ac1ed8@nixpkgs.nixlore.dev>
References: <219493@nixpkgs.nixlore.dev> <219493.patch.deb1d7ac1ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219493#discussion_r1147615047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -125,91 +171,137 @@ let
> [...]
> +        version = "7.9.2";
> +        src = fetchFromGitHub {
> +          owner = "facebook";
> +          repo = "rocksdb";
> +          rev = "refs/tags/v7.9.2";
> +          hash = "sha256-5P7IqJ14EZzDkbjaBvbix04ceGGdlWBuVFH/5dpD5VM=";
> +        };
> +      }))

Please move that into a let in
