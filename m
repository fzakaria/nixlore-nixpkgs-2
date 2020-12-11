From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowmachine: init at 1.0.1
Date: Fri, 11 Dec 2020 08:23:41 +0000
Message-ID: <105895.rc540769565@nixpkgs.nixlore.dev>
In-Reply-To: <105895.patch.6a3c77774b4c@nixpkgs.nixlore.dev>
References: <105895@nixpkgs.nixlore.dev> <105895.patch.6a3c77774b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105895#discussion_r540769565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/snowmachine/default.nix b/pkgs/applications/snowmachine/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1v385hhxy2a8vx5p0fhn0di8l4qfpb0a86j6nwsg0aw6ngb09qf1";
> +  };
> +
> +  buildInputs = [ setuptools-git ];
> +  propagatedBuildInputs = [ click colorama ];
> +

```suggestion
  doCheck = false;
```

Does the package contain tests? Can we do an pythonImportsCheck?
