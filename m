From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Tue, 25 Apr 2023 01:45:00 +0000
Message-ID: <227560.rc1175931638@nixpkgs.nixlore.dev>
In-Reply-To: <227560.rc1175765520@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev> <227560.rc1175765520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#discussion_r1175931638
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -90,6 +90,11 @@ rec {
>      config = "mipsel-unknown-linux-gnu";
>    } // platforms.fuloong2f_n32;
>  
> +  loongnix = {
> +    config = "loongarch64-unknown-linux-gnu";
> +    gcc = { arch = "loongarch64"; };

Can you explain it in detail? I not sure what did you mean.
