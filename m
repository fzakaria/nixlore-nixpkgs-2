From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabcode: init at git-2020-05-13
Date: Mon, 13 Jul 2020 20:53:11 +0000
Message-ID: <92697.rc453925903@nixpkgs.nixlore.dev>
In-Reply-To: <92697.patch.18ce5dbba423@nixpkgs.nixlore.dev>
References: <92697@nixpkgs.nixlore.dev> <92697.patch.18ce5dbba423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92697#discussion_r453925903
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jabcode/default.nix b/pkgs/development/libraries/jabcode/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cp build/* $out/lib
> +  '' else ''
> +    mkdir -p $out/bin
> +    cp -RT bin $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "JAB bar code ${subproject}";

```suggestion
    description = "A high-capacity 2D color bar code (${subproject}).";
```
