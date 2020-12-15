From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: wrapper updating an addon perserves addon settings
Date: Tue, 15 Dec 2020 20:58:31 +0000
Message-ID: <106000.rc543681571@nixpkgs.nixlore.dev>
In-Reply-To: <106000.rc543673938@nixpkgs.nixlore.dev>
References: <106000@nixpkgs.nixlore.dev> <106000.rc543673938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106000#discussion_r543681571
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -179,7 +192,7 @@ let
>          mkdir -p $out/Applications
>          cp -R --no-preserve=mode,ownership ${browser}/Applications/${browserName}.app $out/Applications
>          rm -f $out${browser.execdir or "/bin"}/${browserName}
> -      '' + ''
> +        '' + ''

```suggestion
      '' + ''
```
