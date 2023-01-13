From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 18:58:50 +0000
Message-ID: <208414.rc1069881020@nixpkgs.nixlore.dev>
In-Reply-To: <208414.rc1069858177@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev> <208414.rc1069858177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#discussion_r1069881020
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/java.nix b/nixos/modules/programs/java.nix
> @@ -5,11 +5,9 @@
> [...]
>  
> -let
> -  cfg = config.programs.java;
> -in
> +let cfg = config.programs.java;
>  
> -{
> +in {

I see the original styling that was there more, but I also don't really care much either way
