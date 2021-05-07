From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add meta.mainProgram to dbeaver and jellyfin-media-player
Date: Fri, 07 May 2021 15:18:25 +0000
Message-ID: <122034.rc628297813@nixpkgs.nixlore.dev>
In-Reply-To: <122034.rc628280526@nixpkgs.nixlore.dev>
References: <122034@nixpkgs.nixlore.dev> <122034.rc628280526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122034#discussion_r628297813
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dbeaver/default.nix b/pkgs/applications/misc/dbeaver/default.nix
> @@ -151,5 +151,6 @@ stdenv.mkDerivation rec {
>      license = licenses.asl20;
>      platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ];
>      maintainers = with maintainers; [ jojosch ];
> +    mainProgram = "dbeaver";

Yeah, that's probably the better solution (see also https://repology.org/project/dbeaver/versions vs https://repology.org/project/dbeaver-ce/versions).
