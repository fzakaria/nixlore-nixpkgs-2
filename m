From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: works on darwin platform too
Date: Sat, 05 Jun 2021 17:55:25 +0000
Message-ID: <125713.rc646018100@nixpkgs.nixlore.dev>
In-Reply-To: <125713.patch.5c6874adbd70@nixpkgs.nixlore.dev>
References: <125713@nixpkgs.nixlore.dev> <125713.patch.5c6874adbd70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125713#discussion_r646018100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gixy/default.nix b/pkgs/tools/admin/gixy/default.nix
> @@ -38,6 +38,6 @@ python3.pkgs.buildPythonApplication rec {
>      homepage = "https://github.com/yandex/gixy";
>      license = licenses.mpl20;
>      maintainers = [ maintainers.willibutz ];
> -    platforms = platforms.linux;
> +    platforms = with platforms; linux ++ darwin;

```suggestion
    platforms = platforms.unix;
```
