From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygame-gui: 0.5.7 -> 0.6.4
Date: Mon, 07 Feb 2022 23:18:43 +0000
Message-ID: <158515.rc801140376@nixpkgs.nixlore.dev>
In-Reply-To: <158515.patch.0d4a184eb97e@nixpkgs.nixlore.dev>
References: <158515@nixpkgs.nixlore.dev> <158515.patch.0d4a184eb97e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158515#discussion_r801140376
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-i18n/default.nix b/pkgs/development/python-modules/python-i18n/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "danhper";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "6FahoHZqaOWYGaT9RqLARCm2kLfUIlYuauB6+0eX7jA=";
> +  };
> +
> +  checkInputs = [ pyyaml ];

can we add a `pytestCheckHook`?
