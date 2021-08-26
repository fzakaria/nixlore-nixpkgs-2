From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpa2common: init at 2.2.14
Date: Thu, 26 Aug 2021 13:41:36 +0000
Message-ID: <134965.rc696642027@nixpkgs.nixlore.dev>
In-Reply-To: <134965.rc696636766@nixpkgs.nixlore.dev>
References: <134965@nixpkgs.nixlore.dev> <134965.rc696636766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134965#discussion_r696642027
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arpa2common/default.nix b/pkgs/development/libraries/arpa2common/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    e2fsprogs
> +    lmdb
> +    openssl
> +    ragel
> +  ];
> +

They only do if we manually set `configurePhase`. Seems to be a general `cmake` issue in Nix.
