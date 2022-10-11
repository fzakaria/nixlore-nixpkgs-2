From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-xcaplib: init at 2.0.1
Date: Tue, 11 Oct 2022 21:13:46 +0000
Message-ID: <188021.rc992783983@nixpkgs.nixlore.dev>
In-Reply-To: <188021.patch.59c14956a28a@nixpkgs.nixlore.dev>
References: <188021@nixpkgs.nixlore.dev> <188021.patch.59c14956a28a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188021#discussion_r992783983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8714,6 +8714,8 @@ in {
>  
>    python3-saml = callPackage ../development/python-modules/python3-saml { };
>  
> +  python3-xcaplib = callPackage ../development/python-modules/python3-xcaplib { };

```suggestion
  xcaplib = callPackage ../development/python-modules/xcaplib { };
```
~~This matches the import name and is unused~~ but sadly the package name is prefixed with python3 https://github.com/AGProjects/python3-xcaplib/blob/master/setup.py#L7
