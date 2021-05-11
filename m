From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webssh: init at 1.5.3
Date: Tue, 11 May 2021 09:54:11 +0000
Message-ID: <122559.rc630022836@nixpkgs.nixlore.dev>
In-Reply-To: <122559.patch.fc2832653851@nixpkgs.nixlore.dev>
References: <122559@nixpkgs.nixlore.dev> <122559.patch.fc2832653851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122559#discussion_r630022836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webssh/default.nix b/pkgs/development/python-modules/webssh/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Au6PE8jYm8LkEp0B1ymW//ZkrkcV0BauwufQmrHLEU4=";
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ tornado paramiko ];

Missing pythonImportsCheck.
