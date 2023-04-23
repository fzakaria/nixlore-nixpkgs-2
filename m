From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owncloud-client: 2.11.0.8354 -> 3.2.1
Date: Sun, 23 Apr 2023 21:24:14 +0000
Message-ID: <226181.rc1174654662@nixpkgs.nixlore.dev>
In-Reply-To: <226181.rc1174639384@nixpkgs.nixlore.dev>
References: <226181@nixpkgs.nixlore.dev> <226181.rc1174639384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226181#discussion_r1174654662
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix b/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix
> @@ -18,7 +18,7 @@ mkDerivation rec {
>    meta = with lib; {
>      description = "C++ Qt API for Libre Graph, a free API for cloud collaboration inspired by the MS Graph API";
>      homepage = "https://owncloud.org";
> -    maintainers = [ maintainers.qknight ];
> +    maintainers = [ maintainers.qknight maintainers.hellwolf ];

done, to both packages.
