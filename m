From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Tue, 06 Jun 2023 16:36:37 +0000
Message-ID: <229551.rc1219970794@nixpkgs.nixlore.dev>
In-Reply-To: <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1219970794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +  meta = with lib; {
> +    description = "Unofficial Thunderstore mod manager";
> +    homepage = "https://github.com/ebkr/r2modmanPlus";
> +    changelog = "https://github.com/ebkr/r2modmanPlus/releases";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ aidalgol ];
> +    inherit (electron.meta) platforms;
> +    mainProgram = pname;

```suggestion
```
this is the default which should not be repeated
