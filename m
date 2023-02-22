From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile-extras: init at 0.22.1
Date: Wed, 22 Feb 2023 08:25:46 +0000
Message-ID: <215333.rc1113982528@nixpkgs.nixlore.dev>
In-Reply-To: <215333.rc1112789718@nixpkgs.nixlore.dev>
References: <215333@nixpkgs.nixlore.dev> <215333.rc1112789718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215333#discussion_r1113982528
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

Hi, I've changed it now in the way you proposed, but sadly there is no difference. :(
I pushed the change to this PR now, would you be willing to take a look?

Thank you for helping! Sometimes I think I understand how Nix does things, but other times I'm completely at a loss...
