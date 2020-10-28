From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Wed, 28 Oct 2020 17:17:01 +0000
Message-ID: <101533.rc513623294@nixpkgs.nixlore.dev>
In-Reply-To: <101533.rc511609050@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev> <101533.rc511609050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#discussion_r513623294
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "diagrams";
> +  version = "0.17.0";
> +  disabled = ! isPy3k;
> +
> +  # TODO consider packaging from Github: https://github.com/mingrammer/diagrams

I spent a few hours working on this. I am far from a python expert, but it seems like the GitHub repo is structurally quite different from the pypi tarball. I will upload a new branch in a bit with my (unsuccessful) efforts.
