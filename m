From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-image-utils: init at 2012-08-08
Date: Sat, 07 Nov 2020 01:03:29 +0000
Message-ID: <102959.rc519073524@nixpkgs.nixlore.dev>
In-Reply-To: <102959.rc518924581@nixpkgs.nixlore.dev>
References: <102959@nixpkgs.nixlore.dev> <102959.rc518924581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102959#discussion_r519073524
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/android-image-utils/default.nix b/pkgs/development/mobile/android-image-utils/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "1097722a3e5c92e6bef32c1c5eb75f199411c944";
> +    sha256 = "16qwiazik6yqnp2bdrmg603ddz62xk75xqjn5272c4mw5f7kv2q1";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +  buildInputs = [ zlib ];
> +
> +  postPatch = "cd android/image-utils && ls";

I removed the ``ls``.
The position to change dirs was copied from some other packages.
If another position is better, let me know.
