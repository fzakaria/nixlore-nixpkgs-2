From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: 1.9.4 -> 1.9.5
Date: Wed, 15 Mar 2023 14:21:46 +0000
Message-ID: <220577.rc1137162967@nixpkgs.nixlore.dev>
In-Reply-To: <220577.patch.1ef9441823de@nixpkgs.nixlore.dev>
References: <220577@nixpkgs.nixlore.dev> <220577.patch.1ef9441823de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220577#discussion_r1137162967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jsoncpp/default.nix b/pkgs/development/libraries/jsoncpp/default.nix
> @@ -11,25 +11,17 @@
> [...]
>      rev = version;
> -    sha256 = "0qnx5y6c90fphl9mj9d20j2dfgy6s5yr5l0xnzid0vh71zrp6jwv";
> +    sha256 = "sha256-OyfJD19g8cT9wOD0hyJyEw4TbaxZ9eY04396U/7R+hs=";
>    };
>  
> -  patches = [
> -    # Fix for https://github.com/open-source-parsers/jsoncpp/issues/1235.
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
