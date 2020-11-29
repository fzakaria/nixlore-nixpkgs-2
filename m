From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlite: init at 2020-03-31
Date: Sun, 29 Nov 2020 03:06:02 +0000
Message-ID: <92241.rc532143840@nixpkgs.nixlore.dev>
In-Reply-To: <92241.patch.ac6e02d093f5@nixpkgs.nixlore.dev>
References: <92241@nixpkgs.nixlore.dev> <92241.patch.ac6e02d093f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92241#discussion_r532143840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rlite/default.nix b/pkgs/os-specific/linux/rlite/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rlite";
> +    repo = pname;
> +    rev = "0612ddd2423bb00225a573e78194ed7eaafc5604";
> +    sha256 = "1gngcxxl792lqpwdvxqzlajgx3rgxaksxdbj55hjcr4d3qiqq905";
> +  };
> +
> +  buildInputs = stdenv.lib.concatLists [

Please use ++ instead of concatLists.
