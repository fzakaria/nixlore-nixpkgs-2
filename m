From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boron: init at 2.0.8
Date: Fri, 15 Jul 2022 09:59:19 +0000
Message-ID: <180865.rc922013072@nixpkgs.nixlore.dev>
In-Reply-To: <180865.rc921715452@nixpkgs.nixlore.dev>
References: <180865@nixpkgs.nixlore.dev> <180865.rc921715452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180865#discussion_r922013072
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/boron/default.nix b/pkgs/development/interpreters/boron/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-RpnMs9DqcbK/gLDH5x3/DvxodJb4tR76Yk8SbYtIkV4=";
> +  };
> +
> +  # this is not a standard `configure`
> +  configurePhase = ''
> +    patchShebangs .
> +    ./configure
> +  '';

Applied in https://github.com/NixOS/nixpkgs/pull/180865/commits/5bfa1da448c9bb6865e699a373da2f0563c106bc
