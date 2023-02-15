From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Wed, 15 Feb 2023 00:20:27 +0000
Message-ID: <215728.rc1106522057@nixpkgs.nixlore.dev>
In-Reply-To: <215728.rc1106442004@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.rc1106442004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1106522057
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    hash = "sha256-8VpBPtFMSDr5Al72ckRxHjoM4vOCzMl52MlEYyG+MSs=";
> +    fetchSubmodules = true;
> +  };
> +
> +  outputs = [ "bin" "lib" "dev" "out" ];
> +
> +  cmakeFlags = [
> +    # Triangle has unclear licensing situation

Sure, will do
