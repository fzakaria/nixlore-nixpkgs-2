From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanjuuni: 0.3 -> 0.4
Date: Tue, 16 May 2023 19:11:37 +0000
Message-ID: <218516.rc1195589423@nixpkgs.nixlore.dev>
In-Reply-To: <218516.patch.4591fc2d38ae@nixpkgs.nixlore.dev>
References: <218516@nixpkgs.nixlore.dev> <218516.patch.4591fc2d38ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218516#discussion_r1195589423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/sanjuuni/default.nix b/pkgs/tools/graphics/sanjuuni/default.nix
> @@ -36,7 +36,8 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      homepage = "https://github.com/MCJack123/sanjuuni";
> -    description = "A command-line tool that converts images and videos into a format that can be displayed in ComputerCraft";
> +    description =
> +      "A command-line tool that converts images and videos into a format that can be displayed in ComputerCraft";

```suggestion
    description = "A command-line tool that converts images and videos into a format that can be displayed in ComputerCraft";
```
