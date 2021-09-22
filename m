From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.syslog-rfc5424-formatter: init at 1.2.2
Date: Wed, 22 Sep 2021 20:30:40 +0000
Message-ID: <138950.rc714287605@nixpkgs.nixlore.dev>
In-Reply-To: <138950.patch.218af59cb805@nixpkgs.nixlore.dev>
References: <138950@nixpkgs.nixlore.dev> <138950.patch.218af59cb805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138950#discussion_r714287605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix b/pkgs/development/python-modules/syslog-rfc5424-formatter/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "easypost";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "17ym5ls5r6dd9pg9frdz8myfq5fxyqlwdq1gygc9vnrxbgw2c9kb";
> +  };
> +
> +  # Tests are not picked up, review later again
> +  doCheck = false;

Maybe we need to specify a directory to pytest?
