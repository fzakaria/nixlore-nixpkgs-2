From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio: init at 3.5.1
Date: Mon, 21 Feb 2022 15:45:36 +0000
Message-ID: <161222.rc811250970@nixpkgs.nixlore.dev>
In-Reply-To: <161222.patch.e1edefa15766@nixpkgs.nixlore.dev>
References: <161222@nixpkgs.nixlore.dev> <161222.patch.e1edefa15766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161222#discussion_r811250970
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/febio/default.nix b/pkgs/development/libraries/febio/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "febiosoftware";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256:1z8yac9njy5hhhw55myvj6ssq13jmh4lnyhmr63z4545kmhknk9q";
> +  };
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

this shouldn't be needed, iirc `cmakeHook` sets it automatically
