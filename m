From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: 0.0.15.1 -> 0.1.2
Date: Sat, 03 Jul 2021 19:37:17 +0000
Message-ID: <129170.rc663400899@nixpkgs.nixlore.dev>
In-Reply-To: <129170.patch.41490c2bfb88@nixpkgs.nixlore.dev>
References: <129170@nixpkgs.nixlore.dev> <129170.patch.41490c2bfb88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129170#discussion_r663400899
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gruut-ipa/default.nix b/pkgs/development/python-modules/gruut-ipa/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "df74f7dff562d868ad8088b7251f9e7206271d37";
> +    sha256 = "0b2znvjngffxc0mlmqmcai8l22ff09kc39bj6f0lkjw735vclnzh";
> +  };
> +
> +  postPatch = ''
> +    patchShebangs bin/speak-ipa
> +    substituteInPlace bin/speak-ipa \
> +      --replace '${"\${src_dir}:"}' "$out/lib/${python.libPrefix}/site-packages:" \

:rofl:
