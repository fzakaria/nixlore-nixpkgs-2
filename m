From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Tue, 14 Feb 2023 23:43:00 +0000
Message-ID: <215728.rc1106493171@nixpkgs.nixlore.dev>
In-Reply-To: <215728.rc1106442004@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.rc1106442004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1106493171
X-GitHub-Login: davidak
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

Sounds reasonable. Can you add that in a comment in the code so it can be later understood?
