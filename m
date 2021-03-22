From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xandikos: 0.2.5 -> 0.2.6
Date: Mon, 22 Mar 2021 21:35:57 +0000
Message-ID: <117252.rc599091443@nixpkgs.nixlore.dev>
In-Reply-To: <117252.rc599031561@nixpkgs.nixlore.dev>
References: <117252@nixpkgs.nixlore.dev> <117252.rc599031561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117252#discussion_r599091443
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
> @@ -27,10 +27,6 @@ python3Packages.buildPythonApplication rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  postInstall = ''
> -    installManPage xandikos.1
> -  '';

Removed due to https://github.com/jelmer/xandikos/commit/1fc7e78af7ccf17d3b542833ccfea8074b509355
