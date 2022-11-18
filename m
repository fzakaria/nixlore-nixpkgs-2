From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prodict: init at 0.8.6
Date: Fri, 18 Nov 2022 07:02:40 +0000
Message-ID: <189748.rc1026087122@nixpkgs.nixlore.dev>
In-Reply-To: <189748.rc1026075282@nixpkgs.nixlore.dev>
References: <189748@nixpkgs.nixlore.dev> <189748.rc1026075282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189748#discussion_r1026087122
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prodict/default.nix b/pkgs/development/python-modules/prodict/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "ramazanpolat";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-c46JEQFg4KRwerqpMSgh6+tYRpKTOX02Lzsq4/meS3o=";
> +  };
> +
> +  # make setuptools happy on case-sensitive filesystems
> +  postPatch = ''if [[ ! -f README.md ]]; then mv README.MD README.md; fi'';

I previously had it without the conditional but on Darwin it's an error apparently
