From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvdb: 9.1.0 -> 10.0.1, refactor for split outputs
Date: Tue, 03 Jan 2023 21:37:41 +0000
Message-ID: <208281.rc1060975250@nixpkgs.nixlore.dev>
In-Reply-To: <208281.patch.259874362825@nixpkgs.nixlore.dev>
References: <208281@nixpkgs.nixlore.dev> <208281.patch.259874362825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208281#discussion_r1060975250
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvdb/default.nix b/pkgs/development/libraries/openvdb/default.nix
> @@ -3,19 +3,29 @@
> [...]
> -  version = "9.1.0";
> +  version = "10.0.1";
> +
> +  outputs = [ "out" "dev" ];
>  
>    src = fetchFromGitHub {
> -    owner = "dreamworksanimation";
> +    owner = "AcademySoftwareFoundation";

:heavy_check_mark: https://github.com/dreamworksanimation/openvdb redirects to https://github.com/AcademySoftwareFoundation/openvdb
