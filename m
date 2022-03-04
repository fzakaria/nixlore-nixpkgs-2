From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtm: init at 0.6.0
Date: Fri, 04 Mar 2022 10:52:40 +0000
Message-ID: <161464.rc819468204@nixpkgs.nixlore.dev>
In-Reply-To: <161464.patch.d1fa1ca77841@nixpkgs.nixlore.dev>
References: <161464@nixpkgs.nixlore.dev> <161464.patch.d1fa1ca77841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161464#discussion_r819468204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vtm/default.nix b/pkgs/tools/misc/vtm/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://vtm.netxs.online/";
> +    description = "Terminal multiplexer with window manager and session sharing";
> +
> +    license = lib.licenses.mit;
> +
> +    platforms = lib.platforms.all;

```suggestion
    description = "Terminal multiplexer with window manager and session sharing";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
```
