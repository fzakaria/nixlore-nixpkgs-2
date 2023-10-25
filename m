From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Wed, 25 Oct 2023 07:32:27 +0000
Message-ID: <259634.rc1371281310@nixpkgs.nixlore.dev>
In-Reply-To: <259634.rc1370911162@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.rc1370911162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1371281310
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
> @@ -19,15 +18,14 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ qt6.qtbase ];
> +  dontWrapQtApps = true;
>  
>    meta = with lib; {
>      description = "C++ Qt API for Libre Graph, a free API for cloud collaboration inspired by the MS Graph API";
>      homepage = "https://owncloud.org";
> -    maintainers = with maintainers; [ qknight hellwolf ];
> +    maintainers = with maintainers; [ hellwolf ];

This is the new package required by owncound after I started to do more packaging. @qknight is still the maintainer of owncloud.

In fact these 3 packages are so tightly coupled that, at the moment it doesn't make a difference since qknight is still in the maintainer list of owncloud-client package itself.
