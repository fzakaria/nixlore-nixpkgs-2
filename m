From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Tue, 08 Jun 2021 19:12:23 +0000
Message-ID: <123046.rc647724564@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc646045547@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc646045547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r647724564
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
> @@ -0,0 +1,195 @@
> [...]
> +    whitenoise
> +    whoosh
> +    zope_interface
> +  ];
> +
> +  doCheck = true;
> +  checkInputs = with py.pkgs.pythonPackages; [
> +    pytest

Now uses `preCheck` and `postCheck` hooks.
