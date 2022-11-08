From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.docker: 6.0.0 -> 6.0.1
Date: Tue, 08 Nov 2022 00:56:07 +0000
Message-ID: <200024.rc1016040813@nixpkgs.nixlore.dev>
In-Reply-To: <200024.patch.cad704eb95f5@nixpkgs.nixlore.dev>
References: <200024@nixpkgs.nixlore.dev> <200024.patch.cad704eb95f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200024#discussion_r1016040813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/toil/default.nix b/pkgs/applications/science/misc/toil/default.nix
> @@ -37,6 +55,34 @@ python3.pkgs.buildPythonApplication rec {
>      "toil"
>    ];
>  
> +  disabledTestPaths = [
> +    # Tests are reching their timeout

```suggestion
    # Tests are reaching their timeout
```
