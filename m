From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Tue, 03 Nov 2020 11:09:53 +0000
Message-ID: <102613.rc516588308@nixpkgs.nixlore.dev>
In-Reply-To: <102613.patch.6f845f7622da@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev> <102613.patch.6f845f7622da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#discussion_r516588308
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -899,7 +899,7 @@ following are specific to `buildPythonPackage`:
>    install`. To pass options to `python setup.py install`, use
>    `--install-option`. E.g., `pipInstallFlags=["--install-option='--cpp_implementation'"]`.
>  * `pythonPath ? []`: List of packages to be added into `$PYTHONPATH`. Packages
> -  in `pythonPath` are not propagated (contrary to `propagatedBuildInputs`).
> +  in `pythonPath` are not propagated (contrary to `requiredPythonModules`).

need fixing
