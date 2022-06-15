From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages: Add pyocclient and dash bootstrap components
Date: Wed, 15 Jun 2022 14:08:37 +0000
Message-ID: <177038.rc898032030@nixpkgs.nixlore.dev>
In-Reply-To: <177038.patch.83ba1101126e@nixpkgs.nixlore.dev>
References: <177038@nixpkgs.nixlore.dev> <177038.patch.83ba1101126e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177038#discussion_r898032030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-bootstrap-components/default.nix b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pythonImportsCheck = [
> +    "dash_bootstrap_components"
> +  ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-NAdV08pNLlsnRfxnOYeF5nMJL67yCX4olfhYCxrRgW4=";
> +  };

Source should be between version and the used inputs.
