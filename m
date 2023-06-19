From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.warble: init at 1.2.9
Date: Mon, 19 Jun 2023 20:11:46 +0000
Message-ID: <238628.rc1234439724@nixpkgs.nixlore.dev>
In-Reply-To: <238628.patch.ccc140e3cddd@nixpkgs.nixlore.dev>
References: <238628@nixpkgs.nixlore.dev> <238628.patch.ccc140e3cddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238628#discussion_r1234439724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warble/default.nix b/pkgs/development/python-modules/warble/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    bluez
> +  ];
> +
> +  pythonImportsCheck = [ "mbientlab" "mbientlab.warble" ];
> +
> +  meta = with lib; {
> +    description = "Python bindings for MbientLab's Warble library";
> +    homepage = "https://pypi.org/project/warble";

```suggestion
    homepage = "https://github.com/mbientlab/PyWarble";
```
