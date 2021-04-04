From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] tracker: 3.0.3 -> 3.1.1
Date: Sun, 04 Apr 2021 00:39:03 +0000
Message-ID: <118365.rc606727913@nixpkgs.nixlore.dev>
In-Reply-To: <118365.patch.d2bc76e931f7@nixpkgs.nixlore.dev>
References: <118365@nixpkgs.nixlore.dev> <118365.patch.d2bc76e931f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118365#discussion_r606727913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tappy/default.nix b/pkgs/development/python-modules/tappy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-9e7u6/1k5T0yZhdSu0wohYmjuru5bbPzkaTsKfE1nHA=";
> +  };
> +
> +  checkInputs = [ pytestCheckHook ];

Missing pythonImportsCheck.
