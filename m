From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Tue, 11 Jan 2022 16:44:06 +0000
Message-ID: <153896.rc782337610@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.424073c2cd43@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.424073c2cd43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r782337610
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bbox/default.nix b/pkgs/development/python-modules/bbox/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-ucR7mg9eubEefjC7ratEgrb9h++a26z8KV38n3N2kcw=";
> +  };
> +
> +  pythonImportsCheck = [ "bbox" ];
> +
> +  propagatedBuildInputs = [ pyquaternion numpy ];

```suggestion
  propagatedBuildInputs = [ pyquaternion numpy ];

   pythonImportsCheck = [ "bbox" ];
```

Be more inlined with when they are relevant.
