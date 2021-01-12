From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trillian: init at 1.3.11
Date: Tue, 12 Jan 2021 14:47:09 +0000
Message-ID: <109110.rc555826402@nixpkgs.nixlore.dev>
In-Reply-To: <109110.patch.7412b9f06566@nixpkgs.nixlore.dev>
References: <109110@nixpkgs.nixlore.dev> <109110.patch.7412b9f06566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109110#discussion_r555826402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trillian/default.nix b/pkgs/tools/misc/trillian/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv
> +, lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +let

This let in is rather useless. rec is way shorter and nicer.
