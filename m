From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpccm: init at 22.5.0
Date: Wed, 15 Jun 2022 00:51:31 +0000
Message-ID: <177669.rc897430883@nixpkgs.nixlore.dev>
In-Reply-To: <177669.patch.2aad2691bc10@nixpkgs.nixlore.dev>
References: <177669@nixpkgs.nixlore.dev> <177669.patch.2aad2691bc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177669#discussion_r897430883
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/archspec/default.nix b/pkgs/development/python-modules/archspec/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = [ click six ];
> +  checkInputs = [ pytestCheckHook jsonschema ];
> +
> +  pythonImportsCheck = [ "archspec" ];
> +
> +  meta = with lib; {
> +    description = "A library for detecting, labeling, and reasoning about microarchitectures";
> +    homepage = "archspec.readthedocs.io/";

```suggestion
    homepage = "https://archspec.readthedocs.io/en/latest/";
```
