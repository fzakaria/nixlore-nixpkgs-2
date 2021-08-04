From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Wed, 04 Aug 2021 13:24:25 +0000
Message-ID: <119719.rc682612105@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r682612105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share/seafile/sql
> +    cp -r scripts/sql $out/share/seafile
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "File syncing and sharing software with file encryption and group sharing, emphasis on reliability and high performance";

```suggestion
    description = "File syncing and sharing software with file encryption and group sharing, emphasis on reliability and high performance";
```
