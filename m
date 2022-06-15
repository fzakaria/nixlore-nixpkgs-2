From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomobile: 2021-06-14 -> 2022-05-18
Date: Wed, 15 Jun 2022 07:59:09 +0000
Message-ID: <172355.rc897658948@nixpkgs.nixlore.dev>
In-Reply-To: <172355.rc897398150@nixpkgs.nixlore.dev>
References: <172355@nixpkgs.nixlore.dev> <172355.rc897398150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172355#discussion_r897658948
X-GitHub-Login: jakubgs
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

Ah, indeed, thanks.
