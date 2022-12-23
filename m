From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snekim: init at 1.2.0
Date: Fri, 23 Dec 2022 20:23:20 +0000
Message-ID: <199681.rc1056635230@nixpkgs.nixlore.dev>
In-Reply-To: <199681.rc1054785576@nixpkgs.nixlore.dev>
References: <199681@nixpkgs.nixlore.dev> <199681.rc1054785576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199681#discussion_r1056635230
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/snekim/default.nix b/pkgs/games/snekim/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    domain = "codeberg.org";
> +    owner = "annaaurora";
> +    repo = "snekim";
> +    rev = "v${version}";
> +    sha256 = "sha256-Qgvq4CkGvNppYFpITCCifOHtVQYRQJPEK3rTJXQkTvI=";
> +  };
> +
> +  buildInputs = [

I read the nix manual (https://nixos.org/manual/nixpkgs/unstable/#ftn.id-1.4.2.5.5.2, and some other positions) but I still don't understand the difference between the buildInputs. I think uh… buildInputs is only for build-time inputs and propagatedBuildInputs is for build-time and run-time. Is that right?
