From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdt: init at 1.3.3
Date: Sun, 23 Aug 2020 00:32:06 +0000
Message-ID: <96038.rc475152931@nixpkgs.nixlore.dev>
In-Reply-To: <96038.rc475149445@nixpkgs.nixlore.dev>
References: <96038@nixpkgs.nixlore.dev> <96038.rc475149445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96038#discussion_r475152931
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/hdt/default.nix b/pkgs/misc/hdt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "hdt-cpp";
> +    rev = "v${version}";
> +    sha256 = "1vsq80jnix6cy78ayag7v8ajyw7h8dqyad1q6xkf2hzz3skvr34z";
> +  };
> +
> +  phases = "unpackPhase patchPhase preConfigurePhases configurePhase buildPhase installPhase";
> +
> +  buildInputs = [ automake autoconf libtool zlib pkg-config serd ];

Made the changes
