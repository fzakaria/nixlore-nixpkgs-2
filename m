From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 16:14:17 +0000
Message-ID: <217229.rc1112139040@nixpkgs.nixlore.dev>
In-Reply-To: <217229.r1306061390@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.r1306061390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112139040
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +  meta = with lib; {
> +    description = "A package manager for the Zig programming language";
> +    homepage = "https://github.com/nektro/zigmod";
> +    changelog = "https://github.com/nektro/zigmod/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ paveloom ];
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "A package manager for the Zig programming language";
    homepage = "https://github.com/nektro/zigmod";
    changelog = "https://github.com/nektro/zigmod/releases/tag/${version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ paveloom ];
    platforms = lib.platforms.all;
  };
```
