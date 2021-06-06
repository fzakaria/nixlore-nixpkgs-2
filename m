From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Sun, 06 Jun 2021 09:07:32 +0000
Message-ID: <123046.rc646101102@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc646045547@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc646045547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r646101102
X-GitHub-Login: erikarvstedt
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

How would you set up the test-specific env vars with pytestCheckHook?
