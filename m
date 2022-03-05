From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 05 Mar 2022 18:33:21 +0000
Message-ID: <162624.rc820135172@nixpkgs.nixlore.dev>
In-Reply-To: <162624.patch.6959e91eb6b1@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.patch.6959e91eb6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820135172
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/social-auth-core/default.nix b/pkgs/development/python-modules/social-auth-core/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "4.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "af6fc7d9ee39f0aa697cd953121add638fc32a49816341a9838a67904c39e034";
> +  };
> +
> +  doCheck = false;

Please enable tests.
