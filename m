From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irpf: init at 2022-1.0
Date: Tue, 08 Mar 2022 21:57:03 +0000
Message-ID: <163352.rc822106981@nixpkgs.nixlore.dev>
In-Reply-To: <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
References: <163352@nixpkgs.nixlore.dev> <163352.patch.899f1131d406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163352#discussion_r822106981
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/irpf/default.nix b/pkgs/applications/finance/irpf/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    install -Dm644 ${pkgbuild}/irpf.png $out/share/icons/hicolor/128x128/apps/
> +    install -Dm644 ${pkgbuild}/irpf.desktop $out/share/applications/
> +    install -Dm644 ${pkgbuild}/Copyright $out/share/licenses/${pname}/
> +  '';
> +
> +  meta = with lib; {
> +    descriptions = "Programa Oficial da Receita para elaboração do IRPF";

```suggestion
    description = "Programa Oficial da Receita para elaboração do IRPF";
```
ofborg detected this
