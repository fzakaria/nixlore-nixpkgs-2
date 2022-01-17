From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mongomock: init at 3.23.0
Date: Mon, 17 Jan 2022 23:50:40 +0000
Message-ID: <155419.rc786335721@nixpkgs.nixlore.dev>
In-Reply-To: <155419.patch.e1fb40639992@nixpkgs.nixlore.dev>
References: <155419@nixpkgs.nixlore.dev> <155419.patch.e1fb40639992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155419#discussion_r786335721
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mongomock/default.nix b/pkgs/development/python-modules/mongomock/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +
> +  pythonImportsCheck = [ "mongomock" ];
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/mongomock";
> +    description = "Fake pymongo stub for testing simple MongoDB-dependent code";
> +    license = licenses.bsdOriginal;

The license looks like [3-Clause BSD](https://github.com/mongomock/mongomock/blob/develop/LICENSE).

```suggestion
    license = licenses.bsd3;
```
