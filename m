From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.formulaic: init at 0.5.2
Date: Wed, 22 Feb 2023 10:52:09 +0000
Message-ID: <215155.rc1114160116@nixpkgs.nixlore.dev>
In-Reply-To: <215155.patch.f1c10cbffbd2@nixpkgs.nixlore.dev>
References: <215155@nixpkgs.nixlore.dev> <215155.patch.f1c10cbffbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215155#discussion_r1114160116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/interface-meta/default.nix b/pkgs/development/python-modules/interface-meta/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "1.3.0";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "matthewwardrop";
> +    repo = pname;

```suggestion
  pname = "interface-meta";
  version = "1.3.0";
  format = "pyproject";

  disabled = pythonOlder "3.7";

  src = fetchFromGitHub {
    owner = "matthewwardrop";
    repo = "interface_meta";
```
