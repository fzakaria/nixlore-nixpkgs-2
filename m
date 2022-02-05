From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh2md: init at 2.0.0
Date: Sat, 05 Feb 2022 02:14:33 +0000
Message-ID: <158152.rc799926250@nixpkgs.nixlore.dev>
In-Reply-To: <158152.patch.8b619ce24d9b@nixpkgs.nixlore.dev>
References: <158152@nixpkgs.nixlore.dev> <158152.patch.8b619ce24d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158152#discussion_r799926250
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gh2md/default.nix b/pkgs/tools/backup/gh2md/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, six
> +, requests
> +, python-dateutil
> +}:
> +
> +buildPythonPackage rec {

```suggestion
buildPythonApplication rec {
```

it's outside of python-modules
