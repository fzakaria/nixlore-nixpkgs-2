From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karlender: 0.8.0 -> 0.9.0
Date: Thu, 19 Jan 2023 15:07:56 +0000
Message-ID: <211374.rc1081404256@nixpkgs.nixlore.dev>
In-Reply-To: <211374.patch.9d96632af11b@nixpkgs.nixlore.dev>
References: <211374@nixpkgs.nixlore.dev> <211374.patch.9d96632af11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211374#discussion_r1081404256
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/karlender/default.nix b/pkgs/applications/office/karlender/default.nix
> @@ -35,6 +35,7 @@ rustPlatform.buildRustPackage rec {
>  
>    postPatch = ''
>      substituteInPlace src/domain/time.rs --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
> +    substituteInPlace build.rs --replace "// gra::build" "gra::build"

did upstream accidentally comment it?
