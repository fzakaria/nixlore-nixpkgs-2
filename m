From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diylc: init at 4.15.1
Date: Thu, 07 Jan 2021 11:57:42 +0000
Message-ID: <106456.rc553284226@nixpkgs.nixlore.dev>
In-Reply-To: <106456.rc553073032@nixpkgs.nixlore.dev>
References: <106456@nixpkgs.nixlore.dev> <106456.rc553073032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106456#discussion_r553284226
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/diylc/default.nix b/pkgs/applications/science/electronics/diylc/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  inherit pname version;
> +
> +  dontUnpack = true;
> +
> +  buildInputs = [ bash jre8 ];

Seems to be working, so I removed it from `buildInputs`.
