From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domination: init at 1.2.3
Date: Sat, 21 Nov 2020 15:11:47 +0000
Message-ID: <104499.rc528206609@nixpkgs.nixlore.dev>
In-Reply-To: <104499.patch.0667d730bf94@nixpkgs.nixlore.dev>
References: <104499@nixpkgs.nixlore.dev> <104499.patch.0667d730bf94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104499#discussion_r528206609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/domination/default.nix b/pkgs/games/domination/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +in stdenv.mkDerivation {
> +  pname = "domination";
> +  version = "1.2.3";
> +
> +  # The .zip releases do not contain the build.xml file
> +  src = fetchsvn {
> +    url = "https://svn.code.sf.net/p/domination/code/Domination";
> +    rev = "1964";

Where can you find this number? How is this going to work with nixpkgs-update? What happens if it bumps version?
