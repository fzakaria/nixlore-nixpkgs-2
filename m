From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brotlicffi: init at 1.0.9.2
Date: Thu, 29 Jul 2021 08:12:52 +0000
Message-ID: <131896.rc678926676@nixpkgs.nixlore.dev>
In-Reply-To: <131896.patch.7ac716fa2bfa@nixpkgs.nixlore.dev>
References: <131896@nixpkgs.nixlore.dev> <131896.patch.7ac716fa2bfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131896#discussion_r678926676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  preBuild = ''
> +    export USE_SHARED_BROTLI=1
> +  '';
> +
> +  propagatedBuildInputs = [
> +    brotli

Shouldn't something be linked against this which means we do not need to propagate it?
