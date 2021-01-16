From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 16 Jan 2021 02:52:38 +0000
Message-ID: <108562.rc558783631@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558593118@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558593118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558783631
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/zeromq/default.nix b/pkgs/development/octave-modules/zeromq/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "18h1039ri7dr37jv20cvj5vhw7b57frrda0hhbvlgixinbqmn9j7";
> +  };
> +
> +  buildInputs = [
> +    zeromq
> +  ];
> +
> +  meta = with stdenv.lib; {

@SuperSandro2000, can you link to the change? I don't see any way to change `with stdenv.lib` to `with lib` without having to pass `lib` in somewhere else. This would also mean I don't need to pass `stdenv` to any of these package definitions. Is that what you are suggesting?
