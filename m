From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {livesplit-core,redtimer}: init
Date: Thu, 02 Sep 2021 14:05:58 +0000
Message-ID: <135479.rc701118094@nixpkgs.nixlore.dev>
In-Reply-To: <135479.patch.3dd3c78ea9ef@nixpkgs.nixlore.dev>
References: <135479@nixpkgs.nixlore.dev> <135479.patch.3dd3c78ea9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135479#discussion_r701118094
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/redtimer/default.nix b/pkgs/tools/misc/redtimer/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    name = "redtimer-env";
> +    gemdir = ./.;
> +    inherit ruby;
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "redtimer";
> +  version = "unstable-2021-08-01";

Please either use a stable version or add a comment that explains why we package the unstable one.
