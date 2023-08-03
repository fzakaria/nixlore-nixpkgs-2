From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.getExe: Do not make assumptions about the main program
Date: Thu, 03 Aug 2023 13:54:17 +0000
Message-ID: <246386.rc1283242434@nixpkgs.nixlore.dev>
In-Reply-To: <246386.patch.d36353cf86b4@nixpkgs.nixlore.dev>
References: <246386@nixpkgs.nixlore.dev> <246386.patch.d36353cf86b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246386#discussion_r1283242434
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/oddjobd.nix b/nixos/modules/programs/oddjobd.nix
> @@ -10,6 +10,11 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    assertions = [

I really like this pattern!
