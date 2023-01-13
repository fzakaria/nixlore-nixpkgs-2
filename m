From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Fri, 13 Jan 2023 09:34:15 +0000
Message-ID: <210205.rc1069143268@nixpkgs.nixlore.dev>
In-Reply-To: <210205.patch.5bb65387bf4c@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev> <210205.patch.5bb65387bf4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#discussion_r1069143268
X-GitHub-Login: Mic92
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

What is the default font if linux is older than 5.3 and we have set this to an empty string?
