From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spaceFM: Avoid segfault when running under Wayland
Date: Tue, 09 Feb 2021 14:06:01 +0000
Message-ID: <112520.rc572910362@nixpkgs.nixlore.dev>
In-Reply-To: <112520.patch.5937a4aff8cd@nixpkgs.nixlore.dev>
References: <112520@nixpkgs.nixlore.dev> <112520.patch.5937a4aff8cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112520#discussion_r572910362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spacefm/default.nix b/pkgs/applications/misc/spacefm/default.nix
> @@ -4,7 +4,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "spacefm";
> -  version = "1.0.6";
> +  version = "1.0.6-1";

Upstream has no 1.0.6-1 release. Please switch to unstable.
