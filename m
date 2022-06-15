From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages: Add pyocclient and dash bootstrap components
Date: Wed, 15 Jun 2022 14:09:05 +0000
Message-ID: <177038.rc898032590@nixpkgs.nixlore.dev>
In-Reply-To: <177038.patch.83ba1101126e@nixpkgs.nixlore.dev>
References: <177038@nixpkgs.nixlore.dev> <177038.patch.83ba1101126e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177038#discussion_r898032590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-bootstrap-components/default.nix b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "dash-bootstrap-components";
> +  version = "1.1.0";
> +
> +  buildInputs = [
> +    dash
> +  ];

This needs to be propagatedBuildInputs.
