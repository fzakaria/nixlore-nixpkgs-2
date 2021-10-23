From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slides: 0.5.0 -> 0.6.1
Date: Sat, 23 Oct 2021 02:04:07 +0000
Message-ID: <142596.rc734910923@nixpkgs.nixlore.dev>
In-Reply-To: <142596.patch.6e38d72020a2@nixpkgs.nixlore.dev>
References: <142596@nixpkgs.nixlore.dev> <142596.patch.6e38d72020a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142596#discussion_r734910923
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slides/default.nix b/pkgs/applications/misc/slides/default.nix
> @@ -18,13 +25,16 @@ buildGoModule rec {
> [...]
>  
>    ldflags = [
>      "-s" "-w"
>      "-X=main.Version=${version}"
>    ];
>  
> +  # https://github.com/maaslalani/slides/issues/113
> +  doCheck = false;

```suggestion
  doCheck = true;
```
