From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 14 Sep 2023 18:16:12 +0000
Message-ID: <224881.rc1326355454@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1326344501@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1326344501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1326355454
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
> @@ -0,0 +1,257 @@
> [...]
> +(resholve.mkDerivation rec {
> +  pname = "pihole";
> +  version = "5.17.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "pi-hole";
> +    repo = "pi-hole";
> +    rev = "v${finalAttrs.version}";

Fixed once again. Also fixed the pihole build
