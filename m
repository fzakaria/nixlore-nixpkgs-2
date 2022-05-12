From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.httpie-ntlm: init at 1.0.2
Date: Thu, 12 May 2022 12:22:57 +0000
Message-ID: <169302.rc871312716@nixpkgs.nixlore.dev>
In-Reply-To: <169302.patch.6281fca1610c@nixpkgs.nixlore.dev>
References: <169302@nixpkgs.nixlore.dev> <169302.patch.6281fca1610c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169302#discussion_r871312716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpie/default.nix b/pkgs/development/python-modules/httpie/default.nix
> @@ -1,44 +1,66 @@
> [...]
> +    rich
> +    pysocks
>    ];
>  
> -  checkInputs = with python3.pkgs; [
> -    mock
> +  checkInputs = [
>      pytest

```suggestion
```
included in pytestCheckHook
