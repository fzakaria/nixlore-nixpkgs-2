From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pytest-instafail: init at 0.4.2
Date: Wed, 20 Jan 2021 11:16:23 +0000
Message-ID: <110138.rc560881725@nixpkgs.nixlore.dev>
In-Reply-To: <110138.patch.2e36c01b2813@nixpkgs.nixlore.dev>
References: <110138@nixpkgs.nixlore.dev> <110138.patch.2e36c01b2813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110138#discussion_r560881725
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-instafail/default.nix b/pkgs/development/python-modules/pytest-instafail/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "pytest plugin that shows failures and errors instantly instead of waiting until the end of test session";
> +    homepage = "https://github.com/pytest-dev/pytest-instafail";
> +    license = lib.licenses.free;

According to the upstream [license](https://github.com/pytest-dev/pytest-instafail/blob/master/LICENSE) file, the license is BSD Cause 3.

```suggestion
    license = lib.licenses.bsd3;
```
