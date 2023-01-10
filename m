From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simple-dlna-browser: Add new package
Date: Tue, 10 Jan 2023 22:16:43 +0000
Message-ID: <209769.rc1066399398@nixpkgs.nixlore.dev>
In-Reply-To: <209769.rc1065624718@nixpkgs.nixlore.dev>
References: <209769@nixpkgs.nixlore.dev> <209769.rc1065624718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209769#discussion_r1066399398
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/simple-dlna-browser/default.nix b/pkgs/tools/networking/simple-dlna-browser/default.nix
> @@ -0,0 +1,57 @@
> +{ pkgs, lib, ...}:
> +let
> +  buildInputs = with pkgs; [
> +    gnused
> +    socat
> +  ];
> +  binPaths = builtins.map (x: "${x}/bin") buildInputs;

Done in 9ca8ba8
