From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rustPlatform.bindgenHook: init
Date: Wed, 16 Feb 2022 21:15:47 +0000
Message-ID: <159899.rc808459894@nixpkgs.nixlore.dev>
In-Reply-To: <159899.rc806581345@nixpkgs.nixlore.dev>
References: <159899@nixpkgs.nixlore.dev> <159899.rc806581345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159899#discussion_r808459894
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -92,4 +92,13 @@ in {
>            rustBuildPlatform rustTargetPlatform rustTargetPlatformSpec;
>        };
>      } ./maturin-build-hook.sh) {};
> +
> +    rustBindgenHook = callPackage ({clang}: makeSetupHook {

done
