From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: 5.1 -> 5.2
Date: Sun, 10 Jan 2021 06:54:47 +0000
Message-ID: <108912.rc554521693@nixpkgs.nixlore.dev>
In-Reply-To: <108912.patch.8b2edefcd6e8@nixpkgs.nixlore.dev>
References: <108912@nixpkgs.nixlore.dev> <108912.patch.8b2edefcd6e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108912#discussion_r554521693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/languagetool/default.nix b/pkgs/tools/text/languagetool/default.nix
> @@ -2,34 +2,32 @@
> [...]
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ jre ];
>  
>    installPhase = ''
> -    mkdir -p $out/share
> -    mv * $out/share/
> +    mkdir -p "$out/share"
> +    mv -- * "$out/share/"

```suggestion
    mv . $out/share/
```
