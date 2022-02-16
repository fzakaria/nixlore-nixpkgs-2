From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rustPlatform.bindgenHook: init
Date: Wed, 16 Feb 2022 21:16:20 +0000
Message-ID: <159899.rc808460276@nixpkgs.nixlore.dev>
In-Reply-To: <159899.rc806581160@nixpkgs.nixlore.dev>
References: <159899@nixpkgs.nixlore.dev> <159899.rc806581160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159899#discussion_r808460276
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -464,6 +464,8 @@ you of the correct hash.
>    be disabled by setting `dontUseCargoParallelTests`.
>  * `cargoInstallHook`: install binaries and static/shared libraries
>    that were built using `cargoBuildHook`.
> +* `rustBindgenHook`: for crates which use `bindgen` as a build dependency, lets

renamed to bindgenHook
