From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 4.2.2 -> 5.1.2
Date: Sat, 04 Feb 2023 13:33:26 +0000
Message-ID: <180653.rc1096537587@nixpkgs.nixlore.dev>
In-Reply-To: <180653.rc1061758671@nixpkgs.nixlore.dev>
References: <180653@nixpkgs.nixlore.dev> <180653.rc1061758671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180653#discussion_r1096537587
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/spicy/default.nix b/pkgs/development/tools/parsing/spicy/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    repo = "spicy";
> +    rev = "v${version}";
> +    hash = "sha256-HcSDHmPRwfdG0GAsrT4CWvXi6s6xuwHLmHaKDUKlgbM=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake python3 ];
> +  propagatedNativeBuildInputs = [ bison flex ];

Done.
