From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-cadet-pinball: init at unstable-2021-12-02
Date: Wed, 08 Dec 2021 03:34:29 +0000
Message-ID: <149501.rc764524614@nixpkgs.nixlore.dev>
In-Reply-To: <149501.patch.19b685cfe0db@nixpkgs.nixlore.dev>
References: <149501@nixpkgs.nixlore.dev> <149501.patch.19b685cfe0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149501#discussion_r764524614
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildInputs = [
> +    SDL2
> +    SDL2_mixer
> +    cmake
> +    makeWrapper
> +  ];
> +
> +  postInstall = ''

IMO making pname a variable here everywhere really only makes it harder to read.
