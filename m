From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: 0.9.3b -> 0.9.4
Date: Mon, 28 Sep 2020 07:55:45 +0000
Message-ID: <98381.rc495753345@nixpkgs.nixlore.dev>
In-Reply-To: <98381.rc494212517@nixpkgs.nixlore.dev>
References: <98381@nixpkgs.nixlore.dev> <98381.rc494212517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98381#discussion_r495753345
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
> @@ -1,41 +1,75 @@
> [...]
> +  # which contains the latest stable parts definitions
> +  partsSha = "e79a69765026f3fda8aab1b3e7a4952c28047a62";
> +in
> +
>  mkDerivation rec {
>    pname = "fritzing";
> -  version = "0.9.3b";
> +  version = "0.9.4";

I would not want to add this, as it looks ugly to me and is just a (mostly) random number. If this ever happens again and make multiple releases for a version, we might simply append a rev number at the end.

Otherwise, we could just append the build number, without the `CD` prefix...?!
