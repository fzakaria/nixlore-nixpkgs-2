From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsyscall: init at 0.0.3
Date: Tue, 30 Nov 2021 17:29:52 +0000
Message-ID: <145809.rc759507689@nixpkgs.nixlore.dev>
In-Reply-To: <145809.patch.14621240e6ca@nixpkgs.nixlore.dev>
References: <145809@nixpkgs.nixlore.dev> <145809.patch.14621240e6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145809#discussion_r759507689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsyscall/default.nix b/pkgs/development/python-modules/rsyscall/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, openssh
> +, coreutils
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rsyscall";
> +  version = "0.0.3";
> +  disabled = !pythonAtLeast "3.7";

```suggestion
  disabled = pythonOlder "3.7";
```
