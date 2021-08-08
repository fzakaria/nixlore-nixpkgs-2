From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New python packages
Date: Sun, 08 Aug 2021 03:07:39 +0000
Message-ID: <133075.rc684706203@nixpkgs.nixlore.dev>
In-Reply-To: <133075.r724859133@nixpkgs.nixlore.dev>
References: <133075@nixpkgs.nixlore.dev> <133075.r724859133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133075#discussion_r684706203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-J0DLEov9eDgt3zAGOaE3jvfkZYpWKyaLG1K1xzYHx5g=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools_scm ];
> +  buildInputs = [ ];
> +  checkInputs = [ pytest ];

```suggestion
  nativeBuildInputs = [ setuptools-scm ];

  checkInputs = [ pytestCheckHook ];
```
