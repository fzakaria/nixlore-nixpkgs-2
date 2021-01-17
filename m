From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sun, 17 Jan 2021 10:15:32 +0000
Message-ID: <108562.rc559132140@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc558593118@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc558593118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r559132140
X-GitHub-Login: SuperSandro2000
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

https://github.com/NixOS/nixpkgs/pull/109455

>  This would also mean I don't need to pass stdenv to any of these package definitions. Is that what you are suggesting?

Yes
