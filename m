From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyramid_tm: init at 2.4
Date: Sat, 10 Apr 2021 15:01:21 +0000
Message-ID: <119007.rc611055297@nixpkgs.nixlore.dev>
In-Reply-To: <119007.patch.31edfb4d2e08@nixpkgs.nixlore.dev>
References: <119007@nixpkgs.nixlore.dev> <119007.patch.31edfb4d2e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119007#discussion_r611055297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyramid_tm/default.nix b/pkgs/development/python-modules/pyramid_tm/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "5fd6d4ac9181a65ec54e5b280229ed6d8b3ed6a8f5a0bcff05c572751f086533";
> +  };
> +
> +  propagatedBuildInputs = [ pyramid transaction setuptools ];
> +

```suggestion

  checkInputs = [ pytestCheckHook ];

```
