From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pytest-instafail: init at 0.4.2
Date: Wed, 20 Jan 2021 12:24:47 +0000
Message-ID: <110138.rc560920302@nixpkgs.nixlore.dev>
In-Reply-To: <110138.patch.2e36c01b2813@nixpkgs.nixlore.dev>
References: <110138@nixpkgs.nixlore.dev> <110138.patch.2e36c01b2813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110138#discussion_r560920302
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-instafail/default.nix b/pkgs/development/python-modules/pytest-instafail/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "10lpr6mjcinabqynj6v85bvb1xmapnhqmg50nys1r6hg7zgky9qr";
> +  };
> +
> +  checkInputs = [ pytestCheckHook ];
> +

```suggestion
  pythonImportsCheck = [ "pytest_instafail" ];
```

see https://nixos.org/manual/nixpkgs/stable/#python
