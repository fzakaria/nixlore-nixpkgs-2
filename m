From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.1
Date: Thu, 29 Jul 2021 13:35:31 +0000
Message-ID: <131741.rc679156428@nixpkgs.nixlore.dev>
In-Reply-To: <131741.rc679086073@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev> <131741.rc679086073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741#discussion_r679156428
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +, pyqtgraph
> +, notebook
> +, plotly
> +}:
> +
> +# FMPy respects ILP64 only
> +assert stdenv.targetPlatform.is64bit;
> +

Sorry, assert was really a bad choice. Corrected.
