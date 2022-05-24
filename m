From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsverity-utils: init at 1.5
Date: Tue, 24 May 2022 18:50:59 +0000
Message-ID: <154572.rc880847205@nixpkgs.nixlore.dev>
In-Reply-To: <154572.rc880790442@nixpkgs.nixlore.dev>
References: <154572@nixpkgs.nixlore.dev> <154572.rc880790442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154572#discussion_r880847205
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fsverity-utils/default.nix b/pkgs/os-specific/linux/fsverity-utils/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv
> +, lib
> +, fetchgit
> +, openssl
> +, enableShared ? !stdenv.hostPlatform.isStatic
> +, enableManpages ? false

It wasnt about the size, it was about avoiding building pandoc on static/musl builds

I can make it default on
