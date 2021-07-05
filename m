From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diofant: 0.10.0 -> 0.12.0
Date: Mon, 05 Jul 2021 18:20:23 +0000
Message-ID: <129041.rc664080489@nixpkgs.nixlore.dev>
In-Reply-To: <129041.patch.06047727b05d@nixpkgs.nixlore.dev>
References: <129041@nixpkgs.nixlore.dev> <129041.patch.06047727b05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129041#discussion_r664080489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
> @@ -1,39 +1,46 @@
> [...]
> -    sha256 = "0qjg0mmz2cqxryr610mppx3virf1gslzrsk24304502588z53v8w";
> +    sha256 = "sha256-G0CTSoDSduiWxlrk5XjnX5ldNZ9f7yxaJeUPO3ezJgo=";
>    };
>  
>    nativeBuildInputs = [
>      isort
> -    pytestrunner
> +    pytest-runner

Can we patch this out?
