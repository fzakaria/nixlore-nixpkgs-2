From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rsskey: init at 0.2.0
Date: Tue, 09 Aug 2022 06:34:51 +0000
Message-ID: <185118.rc940950590@nixpkgs.nixlore.dev>
In-Reply-To: <185118.rc939434334@nixpkgs.nixlore.dev>
References: <185118@nixpkgs.nixlore.dev> <185118.rc939434334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185118#discussion_r940950590
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdownify/default.nix b/pkgs/development/python-modules/markdownify/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-1hP5WyZJ2Lg8TEyy5sJM6ox99OB9QY+S+iWtDduwReA=";
> +  };
> +
> +  nativeBuildInputs = [ flake8 ];
> +  propagatedBuildInputs = [ beautifulsoup4 six ];
> +  checkInputs = [ pytestCheckHook pytest ];

You're right, it is.
