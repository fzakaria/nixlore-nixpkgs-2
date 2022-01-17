From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentinels: init at 1.0.0
Date: Mon, 17 Jan 2022 23:37:24 +0000
Message-ID: <155418.rc786332642@nixpkgs.nixlore.dev>
In-Reply-To: <155418.patch.0a85191a3ba3@nixpkgs.nixlore.dev>
References: <155418@nixpkgs.nixlore.dev> <155418.patch.0a85191a3ba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155418#discussion_r786332642
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentinels/default.nix b/pkgs/development/python-modules/sentinels/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "sentinels" ];
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/sentinels";
> +    description = "Various objects to denote special meanings in python";
> +    license = licenses.bsdOriginal;

License looks like [BSD3](https://github.com/vmalloc/sentinels/blob/develop/LICENSE).

```suggestion
    license = licenses.bsd3;
```
