From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Tue, 01 Jun 2021 23:52:23 +0000
Message-ID: <123287.rc643558623@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc642106874@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc642106874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r643558623
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/pipeworld/default.nix b/pkgs/applications/window-managers/pipeworld/default.nix
> @@ -22,15 +16,21 @@ stdenv.mkDerivation rec {
> [...]
>    applRoot = pname;
>  
> -  buildInputs = [
> -    arcan
> -    xarcan
> -  ];
> +  buildInputs = [ arcan xarcan ];
> +

Done
