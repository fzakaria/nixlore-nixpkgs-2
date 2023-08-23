From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] walk: init at 1.5.2
Date: Wed, 23 Aug 2023 13:27:04 +0000
Message-ID: <250847.rc1303020902@nixpkgs.nixlore.dev>
In-Reply-To: <250847.rc1302339278@nixpkgs.nixlore.dev>
References: <250847@nixpkgs.nixlore.dev> <250847.rc1302339278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250847#discussion_r1303020902
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/walk/default.nix b/pkgs/applications/file-managers/walk/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "walk";
> +  version = "1.5.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "antonmedv";
> +    repo = "walk";
> +    rev = "v${version}";
> +    sha256 = "sha256-lcXNGmDCXq73gAWFKHHsIb578b1EhznYaGC0myFQym8=";

done!
