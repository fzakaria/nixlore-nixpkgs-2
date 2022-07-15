From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hypothesis: run tests
Date: Fri, 15 Jul 2022 09:20:29 +0000
Message-ID: <181518.rc921982015@nixpkgs.nixlore.dev>
In-Reply-To: <181518.patch.fd05c6b7b406@nixpkgs.nixlore.dev>
References: <181518@nixpkgs.nixlore.dev> <181518.patch.fd05c6b7b406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181518#discussion_r921982015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -4,59 +4,66 @@
>  , fetchFromGitHub
>  , attrs
>  , pexpect
> -, doCheck ? true
> +, doCheck ? false

```suggestion
```
lets do this propery with overrideAttrs
