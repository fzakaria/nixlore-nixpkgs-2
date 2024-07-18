From: "tshaynik" <tshaynik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verovio: init at 4.2.0
Date: Thu, 18 Jul 2024 16:03:53 +0000
Message-ID: <198613.rc1683114885@nixpkgs.nixlore.dev>
In-Reply-To: <198613.rc1682954129@nixpkgs.nixlore.dev>
References: <198613@nixpkgs.nixlore.dev> <198613.rc1682954129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198613#discussion_r1683114885
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verovio/package.nix b/pkgs/by-name/ve/verovio/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  dontConfigure = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    set -exo pipefail

yes, I think this was left over from testing. Removing now.
