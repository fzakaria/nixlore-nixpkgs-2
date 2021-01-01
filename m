From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: init at 1.11.2
Date: Fri, 01 Jan 2021 04:48:14 +0000
Message-ID: <108093.rc550730688@nixpkgs.nixlore.dev>
In-Reply-To: <108093.patch.a57ba9ea13c2@nixpkgs.nixlore.dev>
References: <108093@nixpkgs.nixlore.dev> <108093.patch.a57ba9ea13c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108093#discussion_r550730688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    ninja -f ninja/linux.ninja
> +    cd ../..
> +    ./3rd/luamake/luamake rebuild
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/extras

```suggestion
    mkdir -p $out/bin $out/extras
```
