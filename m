From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Mon, 09 May 2022 12:55:09 +0000
Message-ID: <163964.rc867980740@nixpkgs.nixlore.dev>
In-Reply-To: <163964.patch.1f31b264a44a@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev> <163964.patch.1f31b264a44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#discussion_r867980740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datauri/default.nix b/pkgs/development/python-modules/datauri/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "sha256-Eevd/xxKgxvvsAfI/L/KShH+PfxffBGyVwKewLgyEu0=";
> +  };
> +
> +  pythonImportsCheck = [ "datauri" ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  pytestFlagsArray = [ "tests/" ];

Is this not picked up automatically? If it is please drop it.
