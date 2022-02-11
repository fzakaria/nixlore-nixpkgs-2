From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: add darwin app bundle
Date: Fri, 11 Feb 2022 01:40:29 +0000
Message-ID: <152385.rc804298234@nixpkgs.nixlore.dev>
In-Reply-To: <152385.patch.4d1a32607e77@nixpkgs.nixlore.dev>
References: <152385@nixpkgs.nixlore.dev> <152385.patch.4d1a32607e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152385#discussion_r804298234
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/darwin.nix b/pkgs/applications/networking/instant-messengers/ripcord/darwin.nix
> @@ -0,0 +1,32 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/Applications
> +    cp -r $src/Ripcord.app $out/Applications/
> +
> +    runHook postInstall
> +  '';
> +

Just in case
```suggestion
  dontFixup = true; # modification is not allowed by the license https://cancel.fm/ripcord/shareware-redistribution/

```
