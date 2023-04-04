From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.latex2mathml: init at 3.75.2
Date: Tue, 04 Apr 2023 09:17:54 +0000
Message-ID: <224166.rc1156968124@nixpkgs.nixlore.dev>
In-Reply-To: <224166.rc1156515549@nixpkgs.nixlore.dev>
References: <224166@nixpkgs.nixlore.dev> <224166.rc1156515549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224166#discussion_r1156968124
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/latex2mathml/default.nix b/pkgs/development/python-modules/latex2mathml/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-i/F1B/Rndg66tiKok1PDMK/rT5c2e8upnQrMSCTUzpU=";
> +  };
> +
> +  nativeBuildInputs = [ poetry-core ];
> +  nativeCheckInputs = [ multidict pytestCheckHook pytest-cov xmljson ];
> +

I don't think it is, if you compare the build logs you should see `Check whether the following modules can be imported: latex2mathml` with the argument set, it doesn't happen without it.
