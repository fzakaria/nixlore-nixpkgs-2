From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-louvain: init at 0.15
Date: Wed, 23 Jun 2021 11:06:34 +0000
Message-ID: <127818.rc656990088@nixpkgs.nixlore.dev>
In-Reply-To: <127818.patch.8a2226ca1a94@nixpkgs.nixlore.dev>
References: <127818@nixpkgs.nixlore.dev> <127818.patch.8a2226ca1a94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127818#discussion_r656990088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-louvain/default.nix b/pkgs/development/python-modules/python-louvain/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-KoVu374plSpgpVOKhLt4zKGPaISoi5Ml6FoRyN1JF+s=";
> +  };
> +
> +  propagatedBuildInputs = [ networkx numpy ];
> +

```suggestion

  # no tests
  doCheck = false;

```
