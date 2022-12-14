From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: 0.13.0 -> 0.14.2
Date: Wed, 14 Dec 2022 21:51:24 +0000
Message-ID: <205976.rc1049005953@nixpkgs.nixlore.dev>
In-Reply-To: <205976.rc1048130724@nixpkgs.nixlore.dev>
References: <205976@nixpkgs.nixlore.dev> <205976.rc1048130724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205976#discussion_r1049005953
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -8,16 +8,16 @@
>  
>  buildGoModule rec {
>    pname = "lima";
> -  version = "0.13.0";
> +  version = "0.14.0";

It seems not to compile anyway just now: https://github.com/NixOS/nixpkgs/pull/205976/checks?check_run_id=10079994627
