From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Tue, 22 Nov 2022 22:38:41 +0000
Message-ID: <201248.rc1029883975@nixpkgs.nixlore.dev>
In-Reply-To: <201248.patch.909cfd2b8dd8@nixpkgs.nixlore.dev>
References: <201248@nixpkgs.nixlore.dev> <201248.patch.909cfd2b8dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248#discussion_r1029883975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/kyodialog/default.nix b/pkgs/misc/cups/drivers/kyodialog/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    mkdir -p $out/lib/cups/
> +    mv ./usr/lib/cups/filter/ $out/lib/cups/
> +    # for lib/cups/filter/kyofilter_pre_H
> +    wrapPythonProgramsIn $out/lib/cups/filter "$propagatedBuildInputs"
> +
> +
> +    install -Dm444 usr/share/doc/kyodialog/copyright $out/share/doc/${pname}/copyright
> +

```suggestion
    install -Dm444 usr/share/doc/kyodialog/copyright $out/share/doc/${pname}/copyright
```
