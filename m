From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Wed, 22 Feb 2023 16:06:19 +0000
Message-ID: <217517.rc1114563528@nixpkgs.nixlore.dev>
In-Reply-To: <217517.rc1113798641@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev> <217517.rc1113798641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#discussion_r1114563528
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    cffi
> +    six
> +  ] ++ (with rPackages; [
> +    reticulate
> +  ]);
> +
> +  nativeCheckInputs = [
> +    pytest

It doesn't work either. It's a rather vexing problem. I've tried this with multiple approaches and none of them seem to work except for this one.
