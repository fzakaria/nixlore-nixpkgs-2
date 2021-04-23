From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vulnerability fixups: libnbd: 1.7.5 -> 1.7.7; jasper: 2.0.28 -> 2.0.32
Date: Fri, 23 Apr 2021 23:01:50 +0000
Message-ID: <120466.rc619533956@nixpkgs.nixlore.dev>
In-Reply-To: <120466.patch.f58f7892d15a@nixpkgs.nixlore.dev>
References: <120466@nixpkgs.nixlore.dev> <120466.patch.f58f7892d15a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120466#discussion_r619533956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jasper/default.nix b/pkgs/development/libraries/jasper/default.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "jasper";
> -  version = "2.0.28";
> +  version = "2.0.32";
>  
>    src = fetchFromGitHub {
>      owner = "jasper-software";

Missing hash change.
