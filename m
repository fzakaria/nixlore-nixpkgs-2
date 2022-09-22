From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitstatus: set platforms.all
Date: Thu, 22 Sep 2022 13:11:16 +0000
Message-ID: <192312.rc977637616@nixpkgs.nixlore.dev>
In-Reply-To: <192312.patch.b80dc365f0cd@nixpkgs.nixlore.dev>
References: <192312@nixpkgs.nixlore.dev> <192312.patch.b80dc365f0cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192312#discussion_r977637616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix b/pkgs/applications/version-management/git-and-tools/gitstatus/default.nix
> @@ -86,5 +86,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/romkatv/gitstatus";
>      license = licenses.gpl3Only;
>      maintainers = with maintainers; [ mmlb hexa SuperSandro2000 ];
> +    platforms = platforms.all;

Maybe git.meta.platforms would be more correct but makes no difference in reality.
