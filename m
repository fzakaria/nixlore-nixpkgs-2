From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chrysalis: 0.9.4 -> 0.9.5
Date: Sun, 04 Sep 2022 21:44:50 +0000
Message-ID: <175300.rc962373162@nixpkgs.nixlore.dev>
In-Reply-To: <175300.patch.49a2f1cef3fd@nixpkgs.nixlore.dev>
References: <175300@nixpkgs.nixlore.dev> <175300.patch.49a2f1cef3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175300#discussion_r962373162
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/chrysalis/default.nix b/pkgs/applications/misc/chrysalis/default.nix
> @@ -39,4 +37,6 @@ in appimageTools.wrapAppImage rec {
>      maintainers = with maintainers; [ aw ];
>      platforms = [ "x86_64-linux" ];
>    };
> +

This looks wired
