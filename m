From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomobile: 2021-06-14 -> 2022-05-18
Date: Tue, 14 Jun 2022 23:26:07 +0000
Message-ID: <172355.rc897398150@nixpkgs.nixlore.dev>
In-Reply-To: <172355.patch.53cf6df9d5dc@nixpkgs.nixlore.dev>
References: <172355@nixpkgs.nixlore.dev> <172355.patch.53cf6df9d5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172355#discussion_r897398150
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/gomobile/default.nix b/pkgs/development/mobile/gomobile/default.nix
> @@ -43,19 +42,25 @@ buildGoModule {
> [...]
> +    done
>    '';
>  
>    meta = with lib; {
>      description = "A tool for building and running mobile apps written in Go";
>      homepage = "https://pkg.go.dev/golang.org/x/mobile/cmd/gomobile";
>      license = licenses.bsd3;
> +    platforms = platforms.unix;

```suggestion
```

that is the default of buildGoModule
