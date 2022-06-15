From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages: Add pyocclient and dash bootstrap components
Date: Wed, 15 Jun 2022 14:08:24 +0000
Message-ID: <177038.rc898031769@nixpkgs.nixlore.dev>
In-Reply-To: <177038.patch.3a98ddbaaff2@nixpkgs.nixlore.dev>
References: <177038@nixpkgs.nixlore.dev> <177038.patch.3a98ddbaaff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177038#discussion_r898031769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyocclient/default.nix b/pkgs/development/python-modules/pyocclient/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "pyocclient";
> +  version = "0.6";
> +
> +  buildInputs = [
> +    requests
> +    six
> +  ];
> +

This needs to be propagatedBuildInputs.
