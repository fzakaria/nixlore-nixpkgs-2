From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonnet: 2.5.2 -> 3.0.1
Date: Mon, 19 Jun 2023 21:18:51 +0000
Message-ID: <238601.rc1234483512@nixpkgs.nixlore.dev>
In-Reply-To: <238601.patch.355a2731b821@nixpkgs.nixlore.dev>
References: <238601@nixpkgs.nixlore.dev> <238601.patch.355a2731b821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238601#discussion_r1234483512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +in
> +buildPythonPackage {
> +  inherit pname version src;
> +
> +  format = "pyproject";
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
