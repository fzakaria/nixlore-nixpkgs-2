From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Sun, 23 Jul 2023 16:07:26 +0000
Message-ID: <238392.rc1271474405@nixpkgs.nixlore.dev>
In-Reply-To: <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev> <238392.patch.6c490dca2333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#discussion_r1271474405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/wrapper.nix b/pkgs/games/xash3d/wrapper.nix
> @@ -0,0 +1,44 @@
> [...]
> +  name = "xash3d-${name}";
> +  paths = [ wrapper ];
> +  meta = xash3d-unwrapped.meta // {
> +    longDescription = ''
> +      To be able to run Xash3D, you must first copy the "${gamedir}" folder of your
> +      existing Half-Life installating to $XASH3D_BASEDIR.
> +      By default, this is ${basedir}, but you can also set the
> +      environment variable.

```suggestion
      By default, this is ${basedir}, but you can also set the environment variable.
```
