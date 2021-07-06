From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.datasette-template-sql: init at 1.0.2
Date: Tue, 06 Jul 2021 00:02:58 +0000
Message-ID: <129072.rc664160562@nixpkgs.nixlore.dev>
In-Reply-To: <129072.patch.bf0aecc0b578@nixpkgs.nixlore.dev>
References: <129072@nixpkgs.nixlore.dev> <129072.patch.bf0aecc0b578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129072#discussion_r664160562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datasette/template-sql.nix b/pkgs/development/python-modules/datasette/template-sql.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1ag5f62y445jscxnklcfd84pjinkknmrpk1kmm2j121p7484hrsn";
> +  };
> +
> +  propagatedBuildInputs = [ datasette ];
> +
> +  checkInputs = [ pytestCheckHook pytest pytest-asyncio sqlite-utils ];

```suggestion
  checkInputs = [ pytestCheckHook pytest-asyncio sqlite-utils ];
```
