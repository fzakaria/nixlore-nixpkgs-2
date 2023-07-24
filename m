From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.trafilatura: init at 1.6.3
Date: Mon, 24 Jul 2023 15:56:13 +0000
Message-ID: <244656.rc1272457646@nixpkgs.nixlore.dev>
In-Reply-To: <244656.patch.16d9eff4673f@nixpkgs.nixlore.dev>
References: <244656@nixpkgs.nixlore.dev> <244656.patch.16d9eff4673f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244656#discussion_r1272457646
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3langid/default.nix b/pkgs/development/python-modules/py3langid/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "py3langid" ];
> +
> +  meta = with lib; {
> +    description = "Fork of the language identification tool langid.py, featuring a modernized codebase and faster execution times";
> +    homepage = "https://github.com/adbar/py3langid";
> +    license = licenses.bsd3;

```suggestion
    homepage = "https://github.com/adbar/py3langid";
    changelog = "https://github.com/adbar/py3langid/blob/v${version}HISTORY.rst";
    license = licenses.bsd3;
```
