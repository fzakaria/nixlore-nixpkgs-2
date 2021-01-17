From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.roombapy: init at 1.6.2-1
Date: Sun, 17 Jan 2021 18:17:14 +0000
Message-ID: <109642.rc559218284@nixpkgs.nixlore.dev>
In-Reply-To: <109642.rc559205057@nixpkgs.nixlore.dev>
References: <109642@nixpkgs.nixlore.dev> <109642.rc559205057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109642#discussion_r559218284
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/roombapy/default.nix b/pkgs/development/python-modules/roombapy/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rw60j6ygfbl4mplpgz6iiambv2gbdlf0wgfp4z3z52a2sm0n9a8";
> +  };
> +
> +  propagatedBuildInputs = [ paho-mqtt ];
> +

Since unit tests are now being run, does that make `pythonImportsCheck` irrelevant?
