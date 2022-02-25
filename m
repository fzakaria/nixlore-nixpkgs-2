From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synaesthesia: init at 2.4
Date: Fri, 25 Feb 2022 17:24:29 +0000
Message-ID: <161545.rc814955335@nixpkgs.nixlore.dev>
In-Reply-To: <161545.rc814606271@nixpkgs.nixlore.dev>
References: <161545@nixpkgs.nixlore.dev> <161545.rc814606271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161545#discussion_r814955335
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/synaesthesia/default.nix b/pkgs/applications/audio/synaesthesia/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchzip {
> +    url = "https://logarithmic.net/pfh-files/synaesthesia/synaesthesia-${version}.tar.gz";
> +    sha256 = "0nzsdxbah0shm2vlziaaw3ilzlizd3d35rridkpg40nfxmq84qnx";
> +  };
> +
> +  buildInputs = [
> +    SDL
> +    pkg-config

Ah good catch! Fixed that :)
