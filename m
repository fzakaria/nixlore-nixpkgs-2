From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Wed, 04 Aug 2021 13:25:28 +0000
Message-ID: <119719.rc682612987@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.48934ca5c14c@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.48934ca5c14c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r682612987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-statici18n/default.nix b/pkgs/development/python-modules/django-statici18n/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  # pypi package does not contains test harness
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Helper for generating Javascript catalog to static files";
> +    homepage = "https://github.com/zyegfryed/django-statici18n";
> +    maintainers = with lib.maintainers; [ greizgh schmittlauch ];

license?
