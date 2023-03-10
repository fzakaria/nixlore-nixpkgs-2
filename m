From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Fri, 10 Mar 2023 21:18:51 +0000
Message-ID: <211829.rc1132899082@nixpkgs.nixlore.dev>
In-Reply-To: <211829.patch.18bc6c1176d3@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev> <211829.patch.18bc6c1176d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#discussion_r1132899082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybars3/default.nix b/pkgs/development/python-modules/pybars3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-ashH6QXlO5xbk2rxEskQR14nv3Z/efRSjBb5rx7A4lI=";
> +  };
> +
> +  preCheck = ''rm tests.py'';
> +  checkInputs = [ unittestCheckHook ];
> +
> +  propagatedBuildInputs = [ pymeta3 ];

```suggestion
  propagatedBuildInputs = [ pymeta3 ];

  checkInputs = [ unittestCheckHook ];

  preCheck = ''
    rm tests.py
  '';
```
