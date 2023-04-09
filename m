From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradience: init at 0.4.1
Date: Sun, 09 Apr 2023 00:24:48 +0000
Message-ID: <219792.rc1161173650@nixpkgs.nixlore.dev>
In-Reply-To: <219792.patch.2ddd3e3b9f78@nixpkgs.nixlore.dev>
References: <219792@nixpkgs.nixlore.dev> <219792.patch.2ddd3e3b9f78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219792#discussion_r1161173650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/material-color-utilities/default.nix b/pkgs/development/python-modules/material-color-utilities/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ poetry-core ];
> +  propagatedBuildInputs = [ pillow regex ];
> +
> +  meta = with lib; {
> +    description = "Python port of material-color-utilities used for Material You colors";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ getchoo ];
> +    platforms = platforms.all;

```suggestion
```
buildPythonPackage defaults to linux + darwin
