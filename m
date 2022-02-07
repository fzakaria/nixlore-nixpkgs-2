From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polypane: init at 10.0.1
Date: Mon, 07 Feb 2022 13:10:31 +0000
Message-ID: <158159.rc800639150@nixpkgs.nixlore.dev>
In-Reply-To: <158159.patch.832175049e3e@nixpkgs.nixlore.dev>
References: <158159@nixpkgs.nixlore.dev> <158159.patch.832175049e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158159#discussion_r800639150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/polypane/default.nix b/pkgs/applications/networking/browsers/polypane/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +  '';
> +
> +  meta = with lib; {
> +    description = "Browser with unified devtools targeting responsability and acessibility";
> +    longDescription = ''
> +    The stand-alone browser for ambitious developers that want to build responsive, accessible and performant websites in a fraction of the time it takes with other browsers.

```suggestion
      The stand-alone browser for ambitious developers that want to build responsive, accessible and performant websites in a fraction of the time it takes with other browsers.
```
