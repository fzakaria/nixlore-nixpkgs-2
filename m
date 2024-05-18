From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-blezz: init at unstable-2022-09-07
Date: Sat, 18 May 2024 05:30:08 +0000
Message-ID: <221729.rc1605678578@nixpkgs.nixlore.dev>
In-Reply-To: <221729.rc1601132974@nixpkgs.nixlore.dev>
References: <221729@nixpkgs.nixlore.dev> <221729.rc1601132974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221729#discussion_r1605678578
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-blezz/package.nix b/pkgs/by-name/ro/rofi-blezz/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "rofi-blezz";
> +  version = "unstable-2022-09-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "davatorium";
> +    repo = pname;

It's mentioned here: https://github.com/NixOS/nixpkgs/issues/277994
