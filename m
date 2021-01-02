From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdlib-purple: init at 0.7.6
Date: Sat, 02 Jan 2021 00:24:45 +0000
Message-ID: <108181.rc550823953@nixpkgs.nixlore.dev>
In-Reply-To: <108181.patch.27f077908b6b@nixpkgs.nixlore.dev>
References: <108181@nixpkgs.nixlore.dev> <108181.patch.27f077908b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108181#discussion_r550823953
X-GitHub-Login: aanderse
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

I'm pretty sure this is already included by nix.
