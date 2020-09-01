From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Tue, 01 Sep 2020 21:26:30 +0000
Message-ID: <96873.rc481441467@nixpkgs.nixlore.dev>
In-Reply-To: <96873.rc481315416@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev> <96873.rc481315416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r481441467
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework/default.nix b/pkgs/development/python-modules/robotframework/default.nix
> @@ -1,15 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0drsw2jm6qlx9j15lj71l5bwgmsqa36pcqq61rk02xy6zvsp68dd";
>    };
>  
> +  propagatedBuildInputs = [ tkinter ];
> +
> +  checkPhase = ''

Unfortunately, neither had any effect... I suppose I could skip these tests?
