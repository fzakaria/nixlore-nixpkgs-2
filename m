From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.emborg: init at 1.34
Date: Thu, 22 Dec 2022 21:14:18 +0000
Message-ID: <207188.rc1055855147@nixpkgs.nixlore.dev>
In-Reply-To: <207188.patch.2ce4af2f1cd7@nixpkgs.nixlore.dev>
References: <207188@nixpkgs.nixlore.dev> <207188.patch.2ce4af2f1cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207188#discussion_r1055855147
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tidyexc/default.nix b/pkgs/development/python-modules/tidyexc/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  format = "flit";
> +  pythonImportsCheck = [ "tidyexc" ];
> +
> +  meta = with lib; {
> +    description = "Raise rich, helpful exceptions";
> +    homepage = "https://github.com/kalekundert/tidyexc";

```suggestion
    homepage = "https://github.com/kalekundert/tidyexc";
    changelog = "https://github.com/kalekundert/tidyexc/blob/v${version}/CHANGELOG.md";
```
