From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 22 Dec 2022 21:14:13 +0000
Message-ID: <207188.rc1055855095@nixpkgs.nixlore.dev>
In-Reply-To: <207188.patch.defb6bb79809@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.patch.defb6bb79809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1055855095
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shlib/default.nix b/pkgs/development/python-modules/shlib/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = [ "shlib" ];
> +  propagatedBuildInputs = [ braceexpand inform ];
> +
> +  meta = with lib; {
> +    description = "shell library";
> +    homepage = "https://nurdletech.com/linux-utilities/shlib";

The URL give me a 404.

```suggestion
    homepage = "https://github.com/KenKundert/shlib";
    changelog = "https://github.com/KenKundert/shlib/releases/tag/v${version}";
```
