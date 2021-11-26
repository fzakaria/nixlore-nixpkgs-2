From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Fri, 26 Nov 2021 12:19:00 +0000
Message-ID: <147036.rc757456664@nixpkgs.nixlore.dev>
In-Reply-To: <147036.patch.d82ad375116c@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.patch.d82ad375116c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r757456664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-home-client/default.nix b/pkgs/development/python-modules/json-home-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  #TODO: Figure out why Pypi doesn't host the source package
> +  src = fetchFromGitHub {
> +    owner = "plinss";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha512 = "sha512-ZmAWoOu+/SLTLaFDpNoxOeoHOx8tQhsuo+uqyZKXvRaSrJugBhvzH5WkPJ09SCVqSYtLcR2CVAE0vWjzrBJUXw==";

Why are you using sha512?
