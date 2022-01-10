From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuhi: init at 0.5
Date: Mon, 10 Jan 2022 02:47:53 +0000
Message-ID: <153353.rc780870685@nixpkgs.nixlore.dev>
In-Reply-To: <153353.patch.d551a1ce219f@nixpkgs.nixlore.dev>
References: <153353@nixpkgs.nixlore.dev> <153353.patch.d551a1ce219f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153353#discussion_r780870685
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuhi/default.nix b/pkgs/applications/misc/tuhi/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +  checkInputs = with python3Packages; [ flake8 pytest ];
> +  propagatedBuildInputs = with python3Packages; [
> +    svgwrite pyxdg pycairo pygobject3 setuptools-scm
> +  ];
> +
> +  strictDeps = false;
> +  format = "other";

Should be under the version attribute
