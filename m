From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-pidfile: init at 3.0.0
Date: Sun, 04 Jul 2021 22:13:36 +0000
Message-ID: <129272.rc663563199@nixpkgs.nixlore.dev>
In-Reply-To: <129272.patch.b424bbec4117@nixpkgs.nixlore.dev>
References: <129272@nixpkgs.nixlore.dev> <129272.patch.b424bbec4117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129272#discussion_r663563199
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-pidfile/default.nix b/pkgs/development/python-modules/python-pidfile/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-HhCX30G8dfV0WZ/++J6LIO/xvfyRkdPtJkzC2ulUKdA=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    psutil
> +  ];
> +

If there are no test then `doCheck = false;` should be added. 

Let's see...https://github.com/mosquito/python-pidfile/issues/7
