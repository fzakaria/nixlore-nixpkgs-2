From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.librosa: fix required package pooch
Date: Mon, 17 Aug 2020 07:33:26 +0000
Message-ID: <95605.rc471294214@nixpkgs.nixlore.dev>
In-Reply-To: <95605.rc471169036@nixpkgs.nixlore.dev>
References: <95605@nixpkgs.nixlore.dev> <95605.rc471169036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95605#discussion_r471294214
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pooch/default.nix b/pkgs/development/python-modules/pooch/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = true;
> +
> +  checkInputs = [ pytest ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A friend to fetch your data files.";
> +    homepage = "https://github.com/fatiando/pooch";
> +    license = licenses.bsd3;

Oops, I pulled it from a local overlay so I forgot, sorry about that
