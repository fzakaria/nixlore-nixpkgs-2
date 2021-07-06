From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openenclave: init at 0.14.0
Date: Tue, 06 Jul 2021 12:50:46 +0000
Message-ID: <129388.rc664525169@nixpkgs.nixlore.dev>
In-Reply-To: <129388.rc664479595@nixpkgs.nixlore.dev>
References: <129388@nixpkgs.nixlore.dev> <129388.rc664479595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129388#discussion_r664525169
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openenclave/default.nix b/pkgs/development/libraries/openenclave/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    owner = "openenclave";
> +    repo = "openenclave";
> +    rev = "v${version}";
> +    sha256 = "sha256-ffXDVEmTeqNvYJ497LGV8NONu/CibfCZ8+nNsjrONOs=";
> +    fetchSubmodules = true;
> +  };
> +
> +  patchPhase = ''

Changed.
