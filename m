From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 1.16 -> 2.0
Date: Sat, 15 Jan 2022 11:32:23 +0000
Message-ID: <152163.rc785299214@nixpkgs.nixlore.dev>
In-Reply-To: <152163.rc785276013@nixpkgs.nixlore.dev>
References: <152163@nixpkgs.nixlore.dev> <152163.rc785276013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152163#discussion_r785299214
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3596,7 +3596,9 @@ with pkgs;
>  
>    reg = callPackage ../tools/virtualization/reg { };
>  
> -  river = callPackage ../applications/window-managers/river { };
> +  river = callPackage ../applications/window-managers/river {
> +    zig = zig_0_8_1;
> +  };

This change was backported from https://github.com/NixOS/nixpkgs/pull/151518, I'll rebase now that it's merged.
