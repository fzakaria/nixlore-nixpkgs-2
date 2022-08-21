From: "ethanabrooks" <ethanabrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tensorstore: init at 0.1.22
Date: Sun, 21 Aug 2022 21:59:27 +0000
Message-ID: <186656.rc950905448@nixpkgs.nixlore.dev>
In-Reply-To: <186656.rc946793059@nixpkgs.nixlore.dev>
References: <186656@nixpkgs.nixlore.dev> <186656.rc946793059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186656#discussion_r950905448
X-GitHub-Login: ethanabrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorstore/default.nix b/pkgs/development/python-modules/tensorstore/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +  buildInputs = [setuptools-scm];
> +  propagatedBuildInputs = [numpy];
> +  meta = with lib; {
> +    homepage = "https://google.github.io/tensorstore/";
> +    description = "TensorStore is a library for efficiently reading and writing large multi-dimensional arrays.";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [google_opensource jbms tensorstore];

This is done.
