From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-histdb: init at unstable-2022-01-18
Date: Mon, 02 Dec 2024 05:33:14 +0000
Message-ID: <254662.rc1865249990@nixpkgs.nixlore.dev>
In-Reply-To: <254662.patch.05231ef93ffb@nixpkgs.nixlore.dev>
References: <254662@nixpkgs.nixlore.dev> <254662.patch.05231ef93ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254662#discussion_r1865249990
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-histdb/package.nix b/pkgs/by-name/zs/zsh-histdb/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    wrapProgram $out/share/zsh-histdb/sqlite-history.zsh --set PATH ${deps_path}
> +    wrapProgram $out/share/zsh-histdb/histdb-interactive.zsh --set PATH ${deps_path}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A slightly better history for zsh";

```suggestion
    description = "Slightly better history for zsh";
```
Please also format the file with the new formatter and maybe bump to the latest version. LGTM otherwise
