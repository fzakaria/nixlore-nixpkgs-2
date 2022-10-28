From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.cargo via cargoSetupHook
Date: Fri, 28 Oct 2022 18:08:32 +0000
Message-ID: <198311.rc1008324787@nixpkgs.nixlore.dev>
In-Reply-To: <198311.patch.bd5a9a3903ff@nixpkgs.nixlore.dev>
References: <198311@nixpkgs.nixlore.dev> <198311.patch.bd5a9a3903ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198311#discussion_r1008324787
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -70,13 +70,17 @@ in {
>  
>          # Target platform
>          rustTarget = ''

Might make sense to rename this, and probably expand the comment a bit to explain what's going on?  You could probably just adapt what I wrote in the other PR if you want.
