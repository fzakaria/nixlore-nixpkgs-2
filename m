From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprine-bin: init at 2.55.2
Date: Thu, 18 Mar 2021 20:06:24 +0000
Message-ID: <108400.rc597206159@nixpkgs.nixlore.dev>
In-Reply-To: <108400.r615827162@nixpkgs.nixlore.dev>
References: <108400@nixpkgs.nixlore.dev> <108400.r615827162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108400#discussion_r597206159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/caprine-bin/dmg.nix b/pkgs/applications/networking/instant-messengers/caprine-bin/dmg.nix
> @@ -0,0 +1,31 @@
> [...]
> +let
> +  pname = "caprine";
> +  nameCamel = "Caprine";
> +  nameSource = "${nameCamel}-${version}.dmg";
> +  nameApp = nameCamel + ".app";
> +  src = fetchurl {
> +    url =
> +      "https://github.com/sindresorhus/caprine/releases/download/v${version}/${nameSource}";

```suggestion
    url = "https://github.com/sindresorhus/caprine/releases/download/v${version}/${nameSource}";
```
