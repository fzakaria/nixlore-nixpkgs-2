From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 13 Mar 2023 22:19:38 +0000
Message-ID: <217229.rc1134673961@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1134673961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  meta = {
> +    description = "A package manager for the Zig programming language";
> +    homepage = "https://github.com/nektro/zigmod";
> +    changelog = "https://github.com/nektro/zigmod/releases/tag/r${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ paveloom ];
> +    platforms = zig.meta.platforms;

```suggestion
    inherit (zig.meta) platforms;
```
