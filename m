From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfs2-utils: init at 3.4.1
Date: Fri, 13 Aug 2021 15:03:59 +0000
Message-ID: <133756.rc688583726@nixpkgs.nixlore.dev>
In-Reply-To: <133756.patch.8c001a4464f3@nixpkgs.nixlore.dev>
References: <133756@nixpkgs.nixlore.dev> <133756.patch.8c001a4464f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133756#discussion_r688583726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/gfs2-utils/default.nix b/pkgs/tools/filesystems/gfs2-utils/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = "https://pagure.io/gfs2-utils";
> +    description = "Tools for creating, checking and working with gfs2 filesystems";
> +    maintainers = with maintainers; [ qyliss ];
> +    license = [ licenses.gpl2Plus licenses.lgpl2Plus ];

```suggestion
    license = with licenses; [ gpl2Plus lgpl2Plus ];
```
