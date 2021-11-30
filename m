From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.sphinxcontrib-sphinxemoji: init at 0.2.0
Date: Tue, 30 Nov 2021 19:12:32 +0000
Message-ID: <145443.rc759584055@nixpkgs.nixlore.dev>
In-Reply-To: <145443@nixpkgs.nixlore.dev>
References: <145443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145443#discussion_r759584055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-sphinxemoji/default.nix b/pkgs/development/python-modules/sphinxcontrib-sphinxemoji/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  propagatedBuildInputs = [ sphinx ];
> +  nativeBuildInputs = [ sphinx ];
> +
> +  meta = with lib; {
> +    description = "extension to use emoji codes in your Sphinx documentation";
> +    homepage = "https://github.com/sphinx-contrib/emojicodes";
> +    license = licenses.mit;

Missing maintainer.
