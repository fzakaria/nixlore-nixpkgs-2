From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Mon, 16 Aug 2021 13:47:09 +0000
Message-ID: <134282.rc689552561@nixpkgs.nixlore.dev>
In-Reply-To: <134282.patch.7afac427b3b0@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev> <134282.patch.7afac427b3b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#discussion_r689552561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stestr/default.nix b/pkgs/development/python-modules/stestr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    # Broken test
> +    "test_empty_with_pretty_out"
> +  ];
> +  pythonImportsCheck = [ "stestr" ];
> +
> +  meta = with lib; {
> +    description = "A parallel Python test runner built around subunit";
> +    homepage = "http://stestr.readthedocs.io/en/latest/";

```suggestion
    homepage = "https://stestr.readthedocs.io/en/latest/";
```
