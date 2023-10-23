From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.complycube: init at 1.1.6
Date: Mon, 23 Oct 2023 23:01:24 +0000
Message-ID: <236895.rc1369356384@nixpkgs.nixlore.dev>
In-Reply-To: <236895.patch.83c57504dc40@nixpkgs.nixlore.dev>
References: <236895@nixpkgs.nixlore.dev> <236895.patch.83c57504dc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236895#discussion_r1369356384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/complycube/default.nix b/pkgs/development/python-modules/complycube/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    inherit version format;
> +    pname = "complycube";
> +    dist = python;
> +    python = "py3";
> +    hash = "sha256-vvhRftkB4GJRS3shpmAPR4hKX4T6vHR6oNl6OQSSXYE=";
> +  };
> +
> +  nativeCheckInputs = [ pytest ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
this allow us to have a stable interface to disable tests
