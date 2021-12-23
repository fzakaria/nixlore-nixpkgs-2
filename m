From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocogitto: init as 4.0.1
Date: Thu, 23 Dec 2021 13:51:25 +0000
Message-ID: <151131.rc774583706@nixpkgs.nixlore.dev>
In-Reply-To: <151131.rc771774789@nixpkgs.nixlore.dev>
References: <151131@nixpkgs.nixlore.dev> <151131.rc771774789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151131#discussion_r774583706
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cocogitto/default.nix b/pkgs/development/tools/cocogitto/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-uSKzHo1lEBiXsi1rOKvfD2zVlkAUVZ5k0y8iiTXYE2A=";
> +  };
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  doCheck = false;

so I have look more closely at the  error is seem to depend on some git setting being already set in to home environment of the build system,  Ill be updating this later today. sorry for the wait
