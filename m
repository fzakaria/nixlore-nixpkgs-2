From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Fri, 13 Jan 2023 10:37:28 +0000
Message-ID: <210205.rc1069223183@nixpkgs.nixlore.dev>
In-Reply-To: <210205.rc1069143268@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev> <210205.rc1069143268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#discussion_r1069223183
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -46,7 +46,7 @@ in
>  
>      font = mkOption {
>        type = with types; either str path;
> -      default = "Lat2-Terminus16";
> +      default = "";

Maybe the doc string should be updated to clarify this.
