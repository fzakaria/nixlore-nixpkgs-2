From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psitransfer: init at 2.0.1
Date: Fri, 03 Dec 2021 19:24:26 +0000
Message-ID: <148054.rc762188927@nixpkgs.nixlore.dev>
In-Reply-To: <148054.patch.b1675725b008@nixpkgs.nixlore.dev>
References: <148054@nixpkgs.nixlore.dev> <148054.patch.b1675725b008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148054#discussion_r762188927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/psitransfer/default.nix b/pkgs/servers/psitransfer/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    # version is not defined in source package.json
> +    # version must also be maintained in node-packages.json for node2nix
> +    version = "2.0.1";
> +
> +    # override node2nix package src to pull pre-built release of same version
> +    src = fetchzip {
> +      url
> +      = "https://github.com/psi-4ward/psitransfer/releases/download/v${version}/psitransfer-v${version}.tar.gz";

```suggestion
      url = "https://github.com/psi-4ward/psitransfer/releases/download/v${version}/psitransfer-v${version}.tar.gz";
```
should fix the highlighting here.
