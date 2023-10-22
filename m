From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Sun, 22 Oct 2023 16:28:16 +0000
Message-ID: <259634.rc1367932882@nixpkgs.nixlore.dev>
In-Reply-To: <259634.patch.d0b83ae0fa3b@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.patch.d0b83ae0fa3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1367932882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
> @@ -19,17 +18,16 @@ stdenv.mkDerivation rec {
> [...]
>      homepage = "https://owncloud.org";
> -    maintainers = with maintainers; [ qknight hellwolf ];
> -    platforms = platforms.unix;
> +    maintainers = with maintainers; [ hellwolf ];
> +    platforms = platforms.all;
>      license = licenses.asl20;
> -    changelog = "https://github.com/owncloud/libre-graph-api-cpp-qt-client/releases/tag/v${version}";
> +    changelog = "https://github.com/owncloud/${pname}/releases/tag/v${version}";

Please revert this line
