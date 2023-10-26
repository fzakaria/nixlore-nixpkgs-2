From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Thu, 26 Oct 2023 00:07:30 +0000
Message-ID: <259634.rc1372433063@nixpkgs.nixlore.dev>
In-Reply-To: <259634.rc1370911162@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.rc1370911162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1372433063
X-GitHub-Login: pbsds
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

checked the `git blame`, looks good
