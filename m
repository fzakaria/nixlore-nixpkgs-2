From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cobang: init at 0.9.6
Date: Fri, 04 Mar 2022 23:33:01 +0000
Message-ID: <149729.rc819983163@nixpkgs.nixlore.dev>
In-Reply-To: <149729.rc819972280@nixpkgs.nixlore.dev>
References: <149729@nixpkgs.nixlore.dev> <149729.rc819972280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149729#discussion_r819983163
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-zbar/default.nix b/pkgs/development/python-modules/python-zbar/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  preBuild = ''
> +    cd python
> +  '';
> +
> +  pythonImportsCheck = [ "zbar" ];
> +
> +  # Three of the tests are failing
> +  doCheck = false;

I ran it again with the checks and it seems the tests are now running fully with no issues. I removed the line.
