From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tumpa: init at 0.1.1
Date: Thu, 07 Jan 2021 13:36:32 +0000
Message-ID: <108522.rc553330395@nixpkgs.nixlore.dev>
In-Reply-To: <108522.rc552501005@nixpkgs.nixlore.dev>
References: <108522@nixpkgs.nixlore.dev> <108522.rc552501005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108522#discussion_r553330395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tumpa/default.nix b/pkgs/development/python-modules/tumpa/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +    johnnycanencrypt
> +    pyside2
> +  ];
> +

pythonImportsCheck is a replacement for tests to know if the module can be imported at all. Please add this.
