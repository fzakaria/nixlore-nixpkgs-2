From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.withings-api: init at 2.4.0
Date: Sun, 16 Oct 2022 19:21:21 +0000
Message-ID: <196312.rc996483406@nixpkgs.nixlore.dev>
In-Reply-To: <196312.patch.d40e8fe85ca1@nixpkgs.nixlore.dev>
References: <196312@nixpkgs.nixlore.dev> <196312.patch.d40e8fe85ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196312#discussion_r996483406
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/withings-api/default.nix b/pkgs/development/python-modules/withings-api/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "withings-api";
> +  version = "2.4.0";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    pname = "withings_api"; # source and whl distribution use _ instead of -

```suggestion
    pname = "withings_api";
```

PEP503 normalization is pretty common, so we can do without the comment.
