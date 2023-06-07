From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard 3.1.4 -> 3.2.5
Date: Wed, 07 Jun 2023 17:55:36 +0000
Message-ID: <236069.rc1221976048@nixpkgs.nixlore.dev>
In-Reply-To: <236069.patch.81a9774d92ad@nixpkgs.nixlore.dev>
References: <236069@nixpkgs.nixlore.dev> <236069.patch.81a9774d92ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236069#discussion_r1221976048
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "3.2.5";
>  
>    src = fetchFromGitHub {
>      owner = "tuxedocomputers";
>      repo = "tuxedo-keyboard";
>      rev = "v${version}";
> -    sha256 = "h6+br+JPEItym83MaVt+xo6o/zMtTv8+wsBoTeYa2AM=";
> +    sha256 = "sha256-pSGshUyim06Sqkp5QFzhUjeIz/N3aORvVt6DEyzQLaU=";

```suggestion
    hash = "sha256-pSGshUyim06Sqkp5QFzhUjeIz/N3aORvVt6DEyzQLaU=";
```
