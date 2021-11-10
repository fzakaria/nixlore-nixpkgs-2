From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 7zz: 21.01 -> 21.04
Date: Wed, 10 Nov 2021 16:10:32 +0000
Message-ID: <145031.rc746745529@nixpkgs.nixlore.dev>
In-Reply-To: <145031.patch.fc7f1c7792fd@nixpkgs.nixlore.dev>
References: <145031@nixpkgs.nixlore.dev> <145031.patch.fc7f1c7792fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145031#discussion_r746745529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -1,47 +1,48 @@
> [...]
> +  enableParallelBuilding = true;
>  
>    installPhase = ''
>      runHook preInstall
> -    install -D -t $out/bin 7zz
> +
> +    install -Dm555 -t $out/bin b/g/7zz
> +    install -Dm444 -t $out/share/doc/${pname} ../../../../DOC/*.txt

```suggestion
    install -Dm444 -t $out/share/doc/7zz ../../../../DOC/*.txt
```
