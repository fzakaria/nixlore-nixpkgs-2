From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.rime: init at 1.4.0
Date: Mon, 30 Nov 2020 15:37:24 +0000
Message-ID: <105449.rc532688784@nixpkgs.nixlore.dev>
In-Reply-To: <105449.patch.1b94c6d0acd4@nixpkgs.nixlore.dev>
References: <105449@nixpkgs.nixlore.dev> <105449.patch.1b94c6d0acd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105449#discussion_r532688784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3033,6 +3033,8 @@ in
>        protobuf = pkgs.protobuf3_8.overrideDerivation (oldAttrs: { stdenv = clangStdenv; });
>      };
>  
> +    rime = callPackage ../tools/inputmethods/ibus-engines/ibus-rime { };

I think this should be put into ``ibus-engines = recurseIntoAttrs {``. @jtojnar
