From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-paranoid: init at 0.2
Date: Tue, 18 Jan 2022 12:01:02 +0000
Message-ID: <155215.rc786682720@nixpkgs.nixlore.dev>
In-Reply-To: <155215.rc786676179@nixpkgs.nixlore.dev>
References: <155215@nixpkgs.nixlore.dev> <155215.rc786676179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155215#discussion_r786682720
X-GitHub-Login: gador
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

Its already added. I rebased this branch on the current master
