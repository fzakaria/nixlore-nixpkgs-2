From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stanza: init 1.3.0
Date: Sat, 13 Nov 2021 19:09:27 +0000
Message-ID: <143679.rc748754915@nixpkgs.nixlore.dev>
In-Reply-To: <143679.rc748751386@nixpkgs.nixlore.dev>
References: <143679@nixpkgs.nixlore.dev> <143679.rc748751386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143679#discussion_r748754915
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    tqdm
> +  ];
> +
> +  # disabled, because the tests try to connect to the internet which
> +  # is forbidden in the sandbox
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ pname ];

Got it.
