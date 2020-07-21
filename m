From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parsedmarc: init at 6.10.0
Date: Tue, 21 Jul 2020 10:39:16 +0000
Message-ID: <92836.rc458001817@nixpkgs.nixlore.dev>
In-Reply-To: <92836.patch.4a95084fa884@nixpkgs.nixlore.dev>
References: <92836@nixpkgs.nixlore.dev> <92836.patch.4a95084fa884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92836#discussion_r458001817
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/collective_checkdocs/default.nix b/pkgs/development/python-modules/collective_checkdocs/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  propagatedBuildInputs = [ docutils ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Distutils command to view and validate restructured text in package's long_description";
> +    homepage = "https://github.com/collective/collective.checkdocs";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ ];

[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) asks for `meta.maintainers` to be set.
