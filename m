From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-paranoid: init at 0.2
Date: Tue, 18 Jan 2022 11:52:21 +0000
Message-ID: <155215.rc786676179@nixpkgs.nixlore.dev>
In-Reply-To: <155215.patch.4396e4f65889@nixpkgs.nixlore.dev>
References: <155215@nixpkgs.nixlore.dev> <155215.patch.4396e4f65889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155215#discussion_r786676179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-paranoid/default.nix b/pkgs/development/python-modules/flask-paranoid/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  pythonImportsCheck = [ "flask_paranoid" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/miguelgrinberg/flask-paranoid/";
> +    description = "Simple user session protection";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ gador ];

Please add yourself as a maintainer by adding an alphabetically sorted entry to `maintainers/maintainer-list.nix` and commit this change into a separate commit with the message ``maintainers: add NAME`` into this PR.

Or you might need to rebase this branch on master if you already added yourself.
