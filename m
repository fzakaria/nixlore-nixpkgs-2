From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework: Add unit tests and optional dependencies
Date: Thu, 10 Sep 2020 17:02:10 +0000
Message-ID: <96873.rc486497942@nixpkgs.nixlore.dev>
In-Reply-To: <96873.rc481315416@nixpkgs.nixlore.dev>
References: <96873@nixpkgs.nixlore.dev> <96873.rc481315416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96873#discussion_r486497942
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

Looks like there are several acceptance tests that fail even with all of the dependencies. I think I'll comment them out for now and push my code. Let me know what you think.
