From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib-purple: init at 0.7.6
Date: Sat, 02 Jan 2021 00:29:31 +0000
Message-ID: <108181.rc550824352@nixpkgs.nixlore.dev>
In-Reply-To: <108181.rc550823953@nixpkgs.nixlore.dev>
References: <108181@nixpkgs.nixlore.dev> <108181.rc550823953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108181#discussion_r550824352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/tdlib-purple/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/tdlib-purple/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "ars3niy";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1inamfzbrz0sy4y431jgwjfg6lz14a7c71khrg02481raxchhzzf";
> +  };
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

Yes, this is set by the setup hook.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L110

Note for me: remove from all cmakeFlags.
