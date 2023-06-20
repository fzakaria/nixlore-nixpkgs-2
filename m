From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.genson: init at 1.2.2
Date: Tue, 20 Jun 2023 11:21:14 +0000
Message-ID: <237775.rc1235121078@nixpkgs.nixlore.dev>
In-Reply-To: <237775.patch.089dcf9e302e@nixpkgs.nixlore.dev>
References: <237775@nixpkgs.nixlore.dev> <237775.patch.089dcf9e302e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237775#discussion_r1235121078
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeBuildInputs = [ unittestCheckHook setuptools ];
> +
> +  propagatedBuildInputs = [ jsonschema ];
> +
> +  pythonImportsCheck = [ pname ];
> +
> +  meta = with lib; {
> +    description = "A powerful, user-friendly JSON Schema generator built in Python.";

```suggestion
    description = "A powerful, user-friendly JSON Schema generator built in Python";
```
Please remove the trailing comma.
