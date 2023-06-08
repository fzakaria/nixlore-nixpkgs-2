From: "rogarb" <rogarb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genesys: init at 1.0.7
Date: Thu, 08 Jun 2023 20:45:36 +0000
Message-ID: <236056.rc1223531759@nixpkgs.nixlore.dev>
In-Reply-To: <236056.rc1221975663@nixpkgs.nixlore.dev>
References: <236056@nixpkgs.nixlore.dev> <236056.rc1221975663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236056#discussion_r1223531759
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/genesys/default.nix b/pkgs/applications/misc/genesys/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # The package is distributed as a prebuilt JAVA binary
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''

Got it (just found the relevant part in the docs, sorry for the noise).
