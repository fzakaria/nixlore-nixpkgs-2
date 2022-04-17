From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.6.7 -> 1.6.8
Date: Sun, 17 Apr 2022 20:02:35 +0000
Message-ID: <166927.rc851798305@nixpkgs.nixlore.dev>
In-Reply-To: <166927.patch.1c02d4252dd7@nixpkgs.nixlore.dev>
References: <166927@nixpkgs.nixlore.dev> <166927.patch.1c02d4252dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166927#discussion_r851798305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -46,9 +46,14 @@ in stdenv.mkDerivation rec {
>    inherit pname version src;
>  
>    buildPhase = ''
> +    VERSION=${version}
> +    SEMVER_STR=${version}

We should probably export those to make sure they are not lost.
