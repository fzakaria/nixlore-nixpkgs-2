From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] free-proxy: init at 1.1.0
Date: Sat, 01 Apr 2023 23:38:40 +0000
Message-ID: <211693.rc1155213240@nixpkgs.nixlore.dev>
In-Reply-To: <211693.patch.6529708814bb@nixpkgs.nixlore.dev>
References: <211693@nixpkgs.nixlore.dev> <211693.patch.6529708814bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211693#discussion_r1155213240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/free-proxy/default.nix b/pkgs/development/python-modules/free-proxy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    lxml
> +    requests
> +  ];
> +
> +  checkPhase = ''
> +    python test_proxy.py

```suggestion
    ${python.interpreter} test_proxy.py
```
