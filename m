From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xemu: 0.7.85 -> 0.7.87
Date: Tue, 25 Apr 2023 15:17:00 +0000
Message-ID: <226516.rc1176675538@nixpkgs.nixlore.dev>
In-Reply-To: <226516.patch.c2f146f31df9@nixpkgs.nixlore.dev>
References: <226516@nixpkgs.nixlore.dev> <226516.patch.c2f146f31df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226516#discussion_r1176675538
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/xemu/default.nix b/pkgs/applications/emulators/xemu/default.nix
> @@ -27,13 +27,13 @@
> [...]
>    pname = "xemu";
> -  version = "0.7.85";
> +  version = "0.7.86";
>  
>    src = fetchFromGitHub {
>      owner = "xemu-project";
> -    repo = "xemu";
> +    repo = finalAttrs.pname;

Leave it as before. There is no reason to parameterize `pname`.
