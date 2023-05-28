From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {xmake-core-sv,tbox,xmake}: init
Date: Sun, 28 May 2023 18:00:36 +0000
Message-ID: <233523.rc1208614425@nixpkgs.nixlore.dev>
In-Reply-To: <233523.patch.643a4d7e460f@nixpkgs.nixlore.dev>
References: <233523@nixpkgs.nixlore.dev> <233523.patch.643a4d7e460f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233523#discussion_r1208614425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/xmake/default.nix b/pkgs/development/tools/build-managers/xmake/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  configureFlags = [ "--external=y" ];
> +
> +  meta = with lib; {
> +    description = "A cross-platform build utility based on Lua";
> +    homepage = "https://xmake.io";
> +    license = licenses.asl20;
> +    platforms = platforms.all;

```suggestion
    platforms = lua.meta.platforms;
```
