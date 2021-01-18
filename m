From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esy: init at 0.6.6
Date: Mon, 18 Jan 2021 12:55:27 +0000
Message-ID: <96234.rc559547551@nixpkgs.nixlore.dev>
In-Reply-To: <96234.patch.027e5e3aadc1@nixpkgs.nixlore.dev>
References: <96234@nixpkgs.nixlore.dev> <96234.patch.027e5e3aadc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96234#discussion_r559547551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cudf/default.nix b/pkgs/development/ocaml-modules/cudf/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildPhase = ''
> +    make all opt
> +  '';
> +
> +  createFindlibDestdir = true;
> +
> +  meta = {
> +    description = "CUDF (for Common Upgradeability Description Format) is a format for describing upgrade scenarios in package-based Free and Open Source Software distribution.";

```suggestion
    description = "Format for describing upgrade scenarios in package-based Free and Open Source Software distribution";
```
