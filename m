From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-one-mono: init at 1.2.0
Date: Tue, 23 May 2023 16:55:50 +0000
Message-ID: <232467.rc1202713409@nixpkgs.nixlore.dev>
In-Reply-To: <232467.rc1201291067@nixpkgs.nixlore.dev>
References: <232467@nixpkgs.nixlore.dev> <232467.rc1201291067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232467#discussion_r1202713409
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  doCheck = false;
> +  dontFixup = true;
> +
> +  # `unzip` is not in the standard environment, so it must be added to
> +  # nativeBuildInputs when the source files are `.zip`

Is it necessary to remove comments? I find them usefull for newcomers that look into derivations to understand how they work
