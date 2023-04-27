From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] UEFI cross: don't overthink it
Date: Thu, 27 Apr 2023 10:26:11 +0000
Message-ID: <228374.rc1178954348@nixpkgs.nixlore.dev>
In-Reply-To: <228374.patch.9fa63d3756cc@nixpkgs.nixlore.dev>
References: <228374@nixpkgs.nixlore.dev> <228374.patch.9fa63d3756cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228374#discussion_r1178954348
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -50,6 +50,7 @@ rec {
>          else if final.isFreeBSD             then "fblibc"
>          else if final.isNetBSD              then "nblibc"
>          else if final.isAvr                 then "avrlibc"
> +        else if final.isGhcjs               then null

Seems unrelated to this PR?
