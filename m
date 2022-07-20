From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbfeeder: init at 1.0.8
Date: Wed, 20 Jul 2022 07:08:29 +0000
Message-ID: <180697.rc925250282@nixpkgs.nixlore.dev>
In-Reply-To: <180697.rc922613912@nixpkgs.nixlore.dev>
References: <180697@nixpkgs.nixlore.dev> <180697.rc922613912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180697#discussion_r925250282
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/rbfeeder/default.nix b/pkgs/applications/radio/rbfeeder/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "rbfeeder";
> +  version = "1.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "airnavsystems";
> +    repo = pname;
> +    rev = "17a5f65da1b9ca1a01c636eb728ea6db9010b708";

It doesn't look like that particular repository provides tags.... Is it even possible to do what you are suggesting in such case?
