From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dragonfly: init at 0.32.0
Date: Thu, 12 Aug 2021 21:00:36 +0000
Message-ID: <131526.rc688081431@nixpkgs.nixlore.dev>
In-Reply-To: <131526.rc687560619@nixpkgs.nixlore.dev>
References: <131526@nixpkgs.nixlore.dev> <131526.rc687560619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131526#discussion_r688081431
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ush/default.nix b/pkgs/development/python-modules/ush/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  format = "wheel";
> +
> +  src = fetchPypi {
> +    inherit pname version format;
> +    sha256 = "JB56zVbn4+xeSNG/D3At4qgHYjMM661E1FfPbeXRtbQ=";
> +  };
> +
> +  pythonImportsCheck = [ "ush" ];

[Yes](https://github.com/tarruda/python-ush/tree/master/tests), and they seem mostly tame but I started getting lazy this deep in the dependency tree after `pytestCheckHook` didn't work for some reason.
