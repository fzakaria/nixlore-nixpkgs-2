From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyvows: init at 3.0.0
Date: Fri, 21 Feb 2025 22:33:11 +0000
Message-ID: <192081.rc1966281770@nixpkgs.nixlore.dev>
In-Reply-To: <192081.patch.add622aa3c47@nixpkgs.nixlore.dev>
References: <192081@nixpkgs.nixlore.dev> <192081.patch.add622aa3c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192081#discussion_r1966281770
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvows/default.nix b/pkgs/development/python-modules/pyvows/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  preggy,
> +  python,
> +  pythonOlder,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyvows";
> +  version = "3.0.0";

```suggestion
  version = "3.0.0";
  pyproject = true;
```
