From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tecoc: 20150606 -> unstable-2020-11-03
Date: Mon, 18 Jan 2021 23:29:27 +0000
Message-ID: <109848.rc559834959@nixpkgs.nixlore.dev>
In-Reply-To: <109848.patch.d7257afaf25e@nixpkgs.nixlore.dev>
References: <109848@nixpkgs.nixlore.dev> <109848.patch.d7257afaf25e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109848#discussion_r559834959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tecoc/default.nix b/pkgs/applications/editors/tecoc/default.nix
> @@ -1,37 +1,47 @@
> [...]
> +    runHook preInstall
> +    install -m755 src/tecoc $out/bin
> +    install -m644 src/aaout.txt doc/* $out/share/doc/${pname}-${version}
> +    install -m644 lib/* lib2/* $out/lib/teco/macros
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''

```suggestion
  postInstall = ''
```
