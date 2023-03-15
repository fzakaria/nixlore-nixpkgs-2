From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.wagtail: init at 4.2
Date: Wed, 15 Mar 2023 15:34:20 +0000
Message-ID: <218587.rc1137313927@nixpkgs.nixlore.dev>
In-Reply-To: <218587.patch.61ddac6d5eb8@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev> <218587.patch.61ddac6d5eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587#discussion_r1137313927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wagtail-factories/tests.nix b/pkgs/development/python-modules/wagtail-factories/tests.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "wagtail-factories-tests";
> +  format = "other";
> +  inherit (wagtail-factories) src version;
> +
> +  dontBuild = true;
> +  dontInstall = true;
> +
> +  # pythonImportsCheck is not used because it requires a Django app

We should move that into the default.nix
