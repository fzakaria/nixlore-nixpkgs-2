From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.10
Date: Mon, 23 Aug 2021 08:33:16 +0000
Message-ID: <128440.rc693770295@nixpkgs.nixlore.dev>
In-Reply-To: <128440.rc661050205@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev> <128440.rc661050205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440#discussion_r693770295
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix b/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  # nix by default strips binaries (to save space?) but there is
> +  # an outstanding issue where this breaks if rpath is set to a longer value
> +  # using patchelf prior
> +  # see: https://github.com/NixOS/patchelf/issues/10
> +  dontStrip = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/blueprint-freespeech/ricochet-refresh/releases/download/v${version}-release/ricochet-refresh-${version}-linux-x86_64.tar.gz";

> looks like plain standard qmake

yepp, see my [ninja edit](https://github.com/NixOS/nixpkgs/pull/128440#issuecomment-903491817)
