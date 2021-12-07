From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd: 249.5 -> 249.7 & various fixes
Date: Tue, 07 Dec 2021 09:01:14 +0000
Message-ID: <149153.rc763774899@nixpkgs.nixlore.dev>
In-Reply-To: <149153.patch.e2f009e5a2f3@nixpkgs.nixlore.dev>
References: <149153@nixpkgs.nixlore.dev> <149153.patch.e2f009e5a2f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149153#discussion_r763774899
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -166,14 +166,6 @@ stdenv.mkDerivation {
>      # all our root unit dirs if they are symlinks. This does exactly what we
>      # need (AFAICT).
>      ./0019-core-handle-lookup-paths-being-symlinks.patch

Minor nit: We should add a link to https://github.com/systemd/systemd/pull/20479 here, so the PR sent upstream can be found easier.
