From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-menu: init at unstable-2021-06-12
Date: Thu, 17 Jun 2021 12:31:47 +0000
Message-ID: <127164.rc653519351@nixpkgs.nixlore.dev>
In-Reply-To: <127164.patch.d3c232b4fff7@nixpkgs.nixlore.dev>
References: <127164@nixpkgs.nixlore.dev> <127164.patch.d3c232b4fff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127164#discussion_r653519351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-menu/default.nix b/pkgs/applications/misc/nwg-menu/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "$out/share")
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nwg-piotr/nwg-grid";

```suggestion
    homepage = "https://github.com/nwg-piotr/nwg-menu";
```
