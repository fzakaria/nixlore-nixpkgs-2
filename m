From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] atuin: set broken for aarch64-darwin
Date: Tue, 07 Dec 2021 19:13:51 +0000
Message-ID: <148544.rc764290644@nixpkgs.nixlore.dev>
In-Reply-To: <148544.rc762495481@nixpkgs.nixlore.dev>
References: <148544@nixpkgs.nixlore.dev> <148544.rc762495481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148544#discussion_r764290644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
> @@ -27,5 +27,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/ellie/atuin";
>      license = licenses.mit;
>      maintainers = [ maintainers.onsails ];
> +    badPlatforms = [ "aarch64-darwin" ];

I would guess that libsodium-sys does not support darwin-arach64.
