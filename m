From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Thu, 15 Apr 2021 21:58:32 +0000
Message-ID: <119573.rc614417395@nixpkgs.nixlore.dev>
In-Reply-To: <119573.rc614402973@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.rc614402973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r614417395
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pySMART_smartx/default.nix b/pkgs/development/python-modules/pySMART_smartx/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "pySMART.smartx";
> +  version = "0.3.10";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16chrzqz3ykpkikfdi71z1g31hm8pij5gs9p6fsxjd6r3awxj1zr";
> +  };
> +

Is `pythonImportsCheck` not part of the normal `buildPythonPackage`?

```text
...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
/nix/store/7a1qrxxdqd4r2vw837fg9yps7vgpipmq-python3.8-pySMART-smartx-0.3.10
```
