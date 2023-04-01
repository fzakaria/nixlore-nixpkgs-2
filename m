From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gut: init at 0.2.7
Date: Sat, 01 Apr 2023 22:44:14 +0000
Message-ID: <224267.rc1155191390@nixpkgs.nixlore.dev>
In-Reply-To: <224267.patch.2c29a384ee25@nixpkgs.nixlore.dev>
References: <224267@nixpkgs.nixlore.dev> <224267.patch.2c29a384ee25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224267#discussion_r1155191390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gut/default.nix b/pkgs/applications/version-management/gut/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "An easy-to-use git client for Windows, macOS, and Linux";
> +    homepage = "https://github.com/slackhq/go-audit";
> +    maintainers = [ lib.maintainers.paveloom ];
> +    license = [ lib.licenses.mit ];
> +    platforms = lib.platforms.all;

```suggestion
```
set by buildGoModule
