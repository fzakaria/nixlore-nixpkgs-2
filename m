From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libsass: init at 0.20.1
Date: Fri, 16 Oct 2020 21:17:30 +0000
Message-ID: <100521.rc506725198@nixpkgs.nixlore.dev>
In-Reply-To: <100521.rc506137222@nixpkgs.nixlore.dev>
References: <100521@nixpkgs.nixlore.dev> <100521.rc506137222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100521#discussion_r506725198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libsass/default.nix b/pkgs/development/python-modules/libsass/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  propagatedBuildInputs = [
> +    six
> +  ];
> +
> +  preBuild = ''
> +    export SYSTEM_SASS=true;
> +  '';
> +

Good that you noticed that. The package has tests but I simply missed checking for them. Learned something for another PR I was doing today anyway. Thanks.
