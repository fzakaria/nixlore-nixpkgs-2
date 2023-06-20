From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.warble: init at 1.2.9
Date: Tue, 20 Jun 2023 09:26:47 +0000
Message-ID: <238628.rc1234995980@nixpkgs.nixlore.dev>
In-Reply-To: <238628.patch.ccc140e3cddd@nixpkgs.nixlore.dev>
References: <238628@nixpkgs.nixlore.dev> <238628.patch.ccc140e3cddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238628#discussion_r1234995980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warble/default.nix b/pkgs/development/python-modules/warble/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-oezcRD1AddWmDYDxueE0EwK0+UN/EZ5GQxwkdCz4xoY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    gcc

```suggestion
```
that should already be present
