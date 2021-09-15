From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libogg: 1.3.4 -> 1.3.5
Date: Wed, 15 Sep 2021 08:40:50 +0000
Message-ID: <137973.rc708970418@nixpkgs.nixlore.dev>
In-Reply-To: <137973.patch.0d977ea9c290@nixpkgs.nixlore.dev>
References: <137973@nixpkgs.nixlore.dev> <137973.patch.0d977ea9c290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137973#discussion_r708970418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libogg/default.nix b/pkgs/development/libraries/libogg/default.nix
> @@ -1,23 +1,15 @@
> [...]
> +    sha256 = "01b7050bghdvbxvw0gzv588fn4a27zh42ljpwzm4vrf8dziipnf4";
>    };
>  
>    outputs = [ "out" "dev" "doc" ];
>  
> -  patches = lib.optionals stdenv.isDarwin [
> -    # Fix unsigned typedefs on darwin. Remove with the next release https://github.com/xiph/ogg/pull/64
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
