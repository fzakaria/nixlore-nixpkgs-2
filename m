From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bavarder: init at 0.1.0
Date: Mon, 01 May 2023 21:36:08 +0000
Message-ID: <228585.rc1181911774@nixpkgs.nixlore.dev>
In-Reply-To: <228585.patch.5325996348b5@nixpkgs.nixlore.dev>
References: <228585@nixpkgs.nixlore.dev> <228585.patch.5325996348b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228585#discussion_r1181911774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/baichat-py/default.nix b/pkgs/development/python-modules/baichat-py/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +  ];
> +
> +  # No tests implemented.
> +  doCheck = false;
> +}

Missing meta and pythonImportsCheck
