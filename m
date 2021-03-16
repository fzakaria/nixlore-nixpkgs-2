From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chromium BSU game
Date: Tue, 16 Mar 2021 14:47:13 +0000
Message-ID: <116460.rc595240304@nixpkgs.nixlore.dev>
In-Reply-To: <116460.patch.b0872a839ac7@nixpkgs.nixlore.dev>
References: <116460@nixpkgs.nixlore.dev> <116460.patch.b0872a839ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116460#discussion_r595240304
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo/default.nix b/pkgs/development/libraries/physics/fastnlo/default.nix
> @@ -9,8 +20,19 @@ stdenv.mkDerivation rec {
> [...]
> +    lhapdf
> +    python2
> +    root
> +    yoda
> +  ];
> +  propagatedBuildInputs = [
> +    zlib
> +  ];

IMO this (`propagatedBuildInputs`) should be left as it was.
