From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 17 Apr 2021 17:26:36 +0000
Message-ID: <119719.rc615280721@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.87eaa6260ea8@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.87eaa6260ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615280721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-formtools/default.nix b/pkgs/development/python-modules/django-formtools/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "2.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1chkbl188yj6hvhh1wgjpfgql553k6hrfwxzb8vv4lfdq41jq9y5";
> +  };
> +
> +  doCheck = false; # require tox and multiple python versions

Missing pythonImportsCheck.
