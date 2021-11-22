From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Mon, 22 Nov 2021 21:24:01 +0000
Message-ID: <146994.rc754645154@nixpkgs.nixlore.dev>
In-Reply-To: <146994.patch.d83369676cfa@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev> <146994.patch.d83369676cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#discussion_r754645154
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlfix/default.nix b/pkgs/development/python-modules/yamlfix/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pythonImportsCheck = [
> +    "yamlfix"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple opinionated yaml formatter that keeps your comments!";
> +    homepage = "https://github.com/lyz-code/yamlfix";
> +    license = licenses.gpl3;

License seems to [`GPLv3+`](https://github.com/lyz-code/yamlfix/blob/master/setup.py#L39).

```suggestion
    license = licenses.gpl3Plus;
```
