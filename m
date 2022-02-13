From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alejandra: 2022-02-10 -> 2022-02-12, add vscode extension
Date: Sun, 13 Feb 2022 12:37:12 +0000
Message-ID: <159705.rc805328413@nixpkgs.nixlore.dev>
In-Reply-To: <159705.patch.2004b62d4471@nixpkgs.nixlore.dev>
References: <159705@nixpkgs.nixlore.dev> <159705.patch.2004b62d4471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159705#discussion_r805328413
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -1,4 +1,5 @@
> -{ config
> +{ alejandra
> +, config

I'm also in favor of sorting this alphabetically, but our current approach is to sort them by order of use.
