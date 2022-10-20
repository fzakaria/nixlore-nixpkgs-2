From: "beezow" <beezow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcfg: init at 0.23
Date: Thu, 20 Oct 2022 02:55:13 +0000
Message-ID: <164515.rc1000095329@nixpkgs.nixlore.dev>
In-Reply-To: <164515.rc999742991@nixpkgs.nixlore.dev>
References: <164515@nixpkgs.nixlore.dev> <164515.rc999742991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164515#discussion_r1000095329
X-GitHub-Login: beezow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcfg/default.nix b/pkgs/development/python-modules/ifcfg/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-YktaxUFpPM0+LOzDSMDogVTe1Kqt0lTLIxIS36r9vQI";
> +  };
> +
> +  nativeBuildInputs = [
> +    python
> +  ];

Yep, I think it was left over from when I was trying to run tests.
