From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafdrop: init at 3.29.0
Date: Tue, 08 Mar 2022 18:05:45 +0000
Message-ID: <162742.rc821933136@nixpkgs.nixlore.dev>
In-Reply-To: <162742.patch.d65b49ba7c1d@nixpkgs.nixlore.dev>
References: <162742@nixpkgs.nixlore.dev> <162742.patch.d65b49ba7c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162742#discussion_r821933136
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/kafdrop/default.nix b/pkgs/development/tools/misc/kafdrop/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      -name resolver-status.properties -or \
> +      -name _remote.repositories \
> +      -delete
> +  '';
> +    dontFixup = true;
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-88pxb9ih0PA9jp13QbycR0w9e7ubT6lRdC3VnrKzG6U=";

```suggestion
    outputHash = "sha256-gIxjxXZq/dTO8mtW2WdGZziuR8q2u1aGTFI8OQHnRdY=";
```
