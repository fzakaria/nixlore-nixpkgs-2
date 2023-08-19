From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pv: 1.6.20 -> 1.7.24
Date: Sat, 19 Aug 2023 21:22:56 +0000
Message-ID: <249594.rc1299269644@nixpkgs.nixlore.dev>
In-Reply-To: <249594.patch.6e94d9399285@nixpkgs.nixlore.dev>
References: <249594@nixpkgs.nixlore.dev> <249594.patch.6e94d9399285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249594#discussion_r1299269644
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pv/default.nix b/pkgs/tools/misc/pv/default.nix
> @@ -1,31 +1,22 @@
> [...]
>    meta = {
> -    homepage = "http://www.ivarch.com/programs/pv";
> +    homepage = "https://www.ivarch.com/programs/pv.shtml";
>      description = "Tool for monitoring the progress of data through a pipeline";
>      license = lib.licenses.artistic2;
> -    maintainers = with lib.maintainers; [ ];
> +    maintainers = with lib.maintainers; [ matthiasbeyer ];
>      platforms = with lib.platforms; all;

```suggestion
    platforms = lib.platforms.all;
```
