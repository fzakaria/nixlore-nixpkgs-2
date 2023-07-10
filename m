From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altgraph: init at 0.17.3
Date: Mon, 10 Jul 2023 10:12:56 +0000
Message-ID: <224856.rc1258027581@nixpkgs.nixlore.dev>
In-Reply-To: <224856.patch.3bdb5541a6f3@nixpkgs.nixlore.dev>
References: <224856@nixpkgs.nixlore.dev> <224856.patch.3bdb5541a6f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224856#discussion_r1258027581
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/altgraph/default.nix b/pkgs/development/python-modules/altgraph/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "ad33358114df7c9416cdb8fa1eaa5852166c505118717021c6a8c7c7abbd03dd";
> +  };
> +
> +  pythonImportsCheck = [ "altgraph" ]

```suggestion
  pythonImportsCheck = [ "altgraph" ];
```
sorry there is a missing `;` :confused:
