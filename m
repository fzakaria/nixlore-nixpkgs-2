From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-obc: init at 1.3.0
Date: Tue, 12 Jul 2022 13:02:25 +0000
Message-ID: <180711.rc918942340@nixpkgs.nixlore.dev>
In-Reply-To: <180711.patch.09e68b853589@nixpkgs.nixlore.dev>
References: <180711@nixpkgs.nixlore.dev> <180711.patch.09e68b853589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180711#discussion_r918942340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/fzf-obc/default.nix b/pkgs/shells/bash/fzf-obc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    install -m644 plugins/kill/* $out/opt/${pname}/plugins/kill
> +    install -m644 plugins/gradle/* $out/opt/${pname}/plugins/gradle
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://fzf-obc.readthedocs.io";
> +    description = "Completion script adding fzf over all know bash completion functions";
> +    license = "unknown";

```suggestion
    license = licenses.unfree;
```
