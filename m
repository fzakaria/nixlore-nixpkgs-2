From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slides: 0.5.0 -> 0.6.1
Date: Sat, 23 Oct 2021 02:03:44 +0000
Message-ID: <142596.rc734910882@nixpkgs.nixlore.dev>
In-Reply-To: <142596.patch.6e38d72020a2@nixpkgs.nixlore.dev>
References: <142596@nixpkgs.nixlore.dev> <142596.patch.6e38d72020a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142596#discussion_r734910882
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slides/default.nix b/pkgs/applications/misc/slides/default.nix
> @@ -1,14 +1,21 @@
> [...]
> +, python3
> +, ruby
> +}:
>  
>  buildGoModule rec {
>    pname = "slides";
> -  version = "0.5.0";
> +  version = "0.6.1";

```suggestion
  version = "0.6.2";
```
