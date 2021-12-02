From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4: 2020.1.2007551 -> 2020.1.2179737
Date: Thu, 02 Dec 2021 04:36:52 +0000
Message-ID: <148241.rc760756556@nixpkgs.nixlore.dev>
In-Reply-To: <148241.rc760753971@nixpkgs.nixlore.dev>
References: <148241@nixpkgs.nixlore.dev> <148241.rc760753971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148241#discussion_r760756556
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "p4";
> -  version = "2020.1.2007551";
> +  version = "2020.1.2179737";

but your fetchurl uses https://www.perforce.com/downloads/perforce/r21.1, so that would be 2021.1, right?
