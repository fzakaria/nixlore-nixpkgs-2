From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 14 Oct 2022 22:41:03 +0000
Message-ID: <192548.rc996200318@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc996072861@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc996072861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r996200318
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -80,12 +93,18 @@ stdenv.mkDerivation rec {
>    ];
>  
>    nativeBuildInputs = [
> +    autoconf # TODO: try removing after updating

No and it is not meant to; the patch needs to be applied to the  `io` package instead, and one other affected package (forgot which, will look it up later). A fixed release of io has already been made, too
