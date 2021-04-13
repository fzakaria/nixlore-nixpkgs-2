From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Tue, 13 Apr 2021 13:02:14 +0000
Message-ID: <119319.rc612425187@nixpkgs.nixlore.dev>
In-Reply-To: <119319.rc612381850@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev> <119319.rc612381850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#discussion_r612425187
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/server.nix b/pkgs/servers/peertube/server.nix
> @@ -0,0 +1,28 @@
> [...]
> +    '';
> +
> +    installPhase = ''
> +      mkdir $out
> +      cp -a dist $out
> +    '';
> +
> +    buildInputs = [ nodejs ];

Oh cool thanks. I pushed a change already that makes sure it's using the same nodejs version as default.nix.
