From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile-extras: init at 0.22.1
Date: Mon, 27 Feb 2023 09:22:40 +0000
Message-ID: <215333.rc1118474198@nixpkgs.nixlore.dev>
In-Reply-To: <215333.rc1112789718@nixpkgs.nixlore.dev>
References: <215333@nixpkgs.nixlore.dev> <215333.rc1112789718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215333#discussion_r1118474198
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-2dMpGLtwIp7+aoOgYav2SAjaKMiXHmmvsWTBEIMKEW4=";
> +  };
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  doCheck = false; # do not run tests because it can't find libqtile anyway

Thanks again for your feedback. I have investigated further (and called in help from the `qtile-extras` developer), but I can't find a way to make those tests pass. I've grouped the failing tests now with a comment that describes the reason or error that makes them fail. What do you think about it now?
