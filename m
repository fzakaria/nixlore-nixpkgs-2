From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] torf-cli: init at 3.4.0
Date: Fri, 07 May 2021 15:11:31 +0000
Message-ID: <121989.rc628291984@nixpkgs.nixlore.dev>
In-Reply-To: <121989.patch.1cfa17245c5a@nixpkgs.nixlore.dev>
References: <121989@nixpkgs.nixlore.dev> <121989.patch.1cfa17245c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121989#discussion_r628291984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/torf-cli/default.nix b/pkgs/tools/misc/torf-cli/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1ad6swad8wpvxlivbrydhjrgjl82xd6pppjl88c6xfkzndydp15c";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ torf pyxdg ];
> +
> +  doCheck = false;

Why did you disable tests?
