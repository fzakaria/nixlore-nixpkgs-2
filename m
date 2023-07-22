From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rauth: init at 0.7.2
Date: Sat, 22 Jul 2023 04:34:48 +0000
Message-ID: <242558.rc1271242783@nixpkgs.nixlore.dev>
In-Reply-To: <242558.rc1271241803@nixpkgs.nixlore.dev>
References: <242558@nixpkgs.nixlore.dev> <242558.rc1271241803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242558#discussion_r1271242783
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rauth/default.nix b/pkgs/development/python-modules/rauth/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = "rauth";
> +    rev = version;
> +    hash = "sha256-wRKZbxZCEfihOaJM8sk8438LE++KJWxdOGImpL1gHa4=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-pycrypdodome-replacement-for-pycrypto.patch";

Addressed in [force-push](https://github.com/NixOS/nixpkgs/compare/92c842ad18ddbf42b1a939f87e57beb1a8925094..57e49fa1057264791d33ba6db9b20aeb356be259)
