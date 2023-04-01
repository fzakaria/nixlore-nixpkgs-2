From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] functiontrace-server: init at 0.5.2
Date: Sat, 01 Apr 2023 03:03:16 +0000
Message-ID: <223682.rc1155046793@nixpkgs.nixlore.dev>
In-Reply-To: <223682.patch.7f14501e42c9@nixpkgs.nixlore.dev>
References: <223682@nixpkgs.nixlore.dev> <223682.patch.7f14501e42c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223682#discussion_r1155046793
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -542,6 +542,9 @@ with pkgs;
>  
>    frugal = callPackage ../development/tools/frugal { };
>  
> +

Remove the extra line here.
