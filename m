From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixgame: init at 0.10.9
Date: Thu, 14 Nov 2024 17:59:37 +0000
Message-ID: <228934.rc1842670184@nixpkgs.nixlore.dev>
In-Reply-To: <228934.patch.18e0e535fea2@nixpkgs.nixlore.dev>
References: <228934@nixpkgs.nixlore.dev> <228934.patch.18e0e535fea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228934#discussion_r1842670184
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lixgame/package.nix b/pkgs/by-name/li/lixgame/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    remove-references-to -t ${ldc} $out/bin/lix
> +  '';
> +
> +  meta = with lib; {
> +    description = "A puzzle game inspired by Lemmings";

```suggestion
    description = "Puzzle game inspired by Lemmings";
```
