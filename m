From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grex: 1.4.2 -> 1.4.4
Date: Thu, 24 Aug 2023 18:22:55 +0000
Message-ID: <251182.rc1304707974@nixpkgs.nixlore.dev>
In-Reply-To: <251182.patch.2ab60c5d2948@nixpkgs.nixlore.dev>
References: <251182@nixpkgs.nixlore.dev> <251182.patch.2ab60c5d2948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251182#discussion_r1304707974
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grex/default.nix b/pkgs/tools/misc/grex/default.nix
> @@ -27,7 +27,9 @@ rustPlatform.buildRustPackage rec {
>    meta = with lib; {
>      description = "A command-line tool for generating regular expressions from user-provided test cases";
>      homepage = "https://github.com/pemistahl/grex";
> +    changelog = "https://github.com/pemistahl/grex/releases/tag/v${version}";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ SuperSandro2000 ];
> +    mainProgram = "weggli";

```suggestion
    mainProgram = "grex";
```
