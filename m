From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python310Packages.fixtures: 3.0.0 -> 4.1.0
Date: Tue, 11 Jul 2023 15:04:18 +0000
Message-ID: <242587.rc1259878245@nixpkgs.nixlore.dev>
In-Reply-To: <242587.patch.5217d01ee8e9@nixpkgs.nixlore.dev>
References: <242587@nixpkgs.nixlore.dev> <242587.patch.5217d01ee8e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242587#discussion_r1259878245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fixtures/default.nix b/pkgs/development/python-modules/fixtures/default.nix
> @@ -1,53 +1,47 @@
> [...]
> -    ${python.interpreter} -m testtools.run fixtures.test_suite
> -  '';
> +    pytestCheckHook
> +  ] ++ passthru.optional-dependencies.streams;
>  
>    meta = {
>      description = "Reusable state for writing clean tests and more";
>      homepage = "https://pypi.python.org/pypi/fixtures";

```suggestion
    homepage = "https://pypi.org/project/fixtures/";
```
