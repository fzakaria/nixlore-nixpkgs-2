From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: 2.1.1 -> 2.1.2
Date: Thu, 24 Dec 2020 23:21:59 +0000
Message-ID: <107550.rc548762084@nixpkgs.nixlore.dev>
In-Reply-To: <107550.patch.4553efaedd2e@nixpkgs.nixlore.dev>
References: <107550@nixpkgs.nixlore.dev> <107550.patch.4553efaedd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107550#discussion_r548762084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
> @@ -9,21 +9,49 @@
> [...]
> +in
> +buildPythonPackage {
> +  inherit pname version src;
> +  disabled = isPy27;
> +
>    propagatedBuildInputs = [ numpy pillow ];
>  
>    checkInputs = [ pytest pytestrunner pytestCheckHook ];

```suggestion
  checkInputs = [ pytestrunner pytestCheckHook ];
```
