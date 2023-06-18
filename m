From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "build-rust-{crate,package}: cleanups"
Date: Sun, 18 Jun 2023 14:32:55 +0000
Message-ID: <238385.rc1233316778@nixpkgs.nixlore.dev>
In-Reply-To: <238385.patch.f8602fa50851@nixpkgs.nixlore.dev>
References: <238385@nixpkgs.nixlore.dev> <238385.patch.f8602fa50851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238385#discussion_r1233316778
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
> @@ -7,7 +7,7 @@
>    dependencies,
>    crateFeatures, crateRenames, libName, release, libPath,
>    crateType, metadata, crateBin, hasCrateBin,
> -  extraRustcOpts,
> +  extraRustcOpts, verbose, colors,

we can probably only revert this part, but I don't want to wait any longer for this
