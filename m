From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zld: 1.3.3 -> 1.3.4
Date: Mon, 29 Aug 2022 20:20:28 +0000
Message-ID: <188830.rc957761045@nixpkgs.nixlore.dev>
In-Reply-To: <188830.patch.9382ce191fb5@nixpkgs.nixlore.dev>
References: <188830@nixpkgs.nixlore.dev> <188830.patch.9382ce191fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188830#discussion_r957761045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zld/default.nix b/pkgs/development/tools/zld/default.nix
> @@ -2,7 +2,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "zld";
> -  version = "1.3.3";
> +  version = "1.3.4";
>    src = fetchzip {
>      url = "https://github.com/michaeleisel/zld/releases/download/${version}/zld.zip";
>      sha256 = "0qb4l7a4vhpnzkgzhw0jivz40jr5gdhqfyynhbkhn7ryh5s52d1p";

You also must update the hash.
