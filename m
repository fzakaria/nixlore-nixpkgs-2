From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sat, 21 Aug 2021 10:53:37 +0000
Message-ID: <133537.rc693339572@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.075d11213142@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.075d11213142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r693339572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-nonfree/default.nix b/pkgs/misc/cups/drivers/foomatic-db-nonfree/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  '';
> +
> +  # we might patch ppd file commands with `patch-ppd-files`,
> +  # but the only command "rastertophaser6100" isn't packaged yet
> +
> +  # compress ppd files
> +  postFixup = ''
> +    >&2 printf 'compressing ppd files\n'

```suggestion
    echo 'compressing ppd files'
```
