From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support synology_dsm component
Date: Sun, 27 Jun 2021 12:23:23 +0000
Message-ID: <128296.rc659313549@nixpkgs.nixlore.dev>
In-Reply-To: <128296.rc659311763@nixpkgs.nixlore.dev>
References: <128296@nixpkgs.nixlore.dev> <128296.rc659311763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128296#discussion_r659313549
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/synologydsm-api/default.nix b/pkgs/development/python-modules/synologydsm-api/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "hacf-fr";
> +    repo = "synologydsm-api";
> +    rev = "v${version}";
> +    sha256 = "0gyahf1x6i6j9pslh1y3pyh3si5jvxb06r1w761b9gsxyk14y1si";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry

I'll file an upstream PR and apply that using `fetchpatch`.
