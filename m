From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Tue, 25 Apr 2023 09:15:28 +0000
Message-ID: <227560.rc1176238743@nixpkgs.nixlore.dev>
In-Reply-To: <227560.rc1176200708@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev> <227560.rc1176200708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#discussion_r1176238743
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -90,6 +90,11 @@ rec {
>      config = "mipsel-unknown-linux-gnu";
>    } // platforms.fuloong2f_n32;
>  
> +  loongarch64-linux = {
> +    config = "loongarch64-unknown-linux-gnu";
> +    gcc = { arch = "loongarch64"; };

Got it. :-)
