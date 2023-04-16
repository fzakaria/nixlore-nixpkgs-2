From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-goodix-550a: init at 0.0.9
Date: Sun, 16 Apr 2023 00:34:56 +0000
Message-ID: <226056.rc1167672479@nixpkgs.nixlore.dev>
In-Reply-To: <226056.patch.057da8964d58@nixpkgs.nixlore.dev>
References: <226056@nixpkgs.nixlore.dev> <226056.patch.057da8964d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226056#discussion_r1167672479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-goodix-550a/default.nix b/pkgs/development/libraries/libfprint-2-tod1-goodix-550a/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    sha256 = "sha256-hg4h7cV88Tmecucf1B4N73Y5z+hJgm6+TgSSESvJ2Jc=";
> +  };
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  unpackPhase = ''
> +    unzip $src
> +    unzip libfprint-tod-goodix-550a-0.0.9.zip

Can't we use fetchzip?
