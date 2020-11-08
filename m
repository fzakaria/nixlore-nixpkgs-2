From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emv: init at 1.0.11
Date: Sun, 08 Nov 2020 01:11:38 +0000
Message-ID: <102846.rc519241549@nixpkgs.nixlore.dev>
In-Reply-To: <102846.rc519206026@nixpkgs.nixlore.dev>
References: <102846@nixpkgs.nixlore.dev> <102846.rc519206026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102846#discussion_r519241549
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emv/default.nix b/pkgs/development/python-modules/emv/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "russss";
> +    repo = "python-emv";
> +    rev = "v${version}";
> +    hash = "sha256:1ldibcy1wgnaimf8ri79lg8im1mhfqajrigfflvizw0hb0ivh8al";
> +  };
> +
> +  checkInputs = [ pytestCheckHook unittest2 ];

Yeah; I was pinned to 1.0.9 because that was the latest version I'd actually tested. 1.0.11 has some fixes I contributed and has now been released so I've updated to that, but it depends on pyscard 2.0.0 which isn't packaged in nixpkgs yet.
