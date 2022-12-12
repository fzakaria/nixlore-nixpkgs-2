From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustPackage: remove git from nativeBuildInputs
Date: Mon, 12 Dec 2022 22:54:19 +0000
Message-ID: <205809.rc1046472043@nixpkgs.nixlore.dev>
In-Reply-To: <205809.patch.f3277bcd0daf@nixpkgs.nixlore.dev>
References: <205809@nixpkgs.nixlore.dev> <205809.patch.f3277bcd0daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205809#discussion_r1046472043
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -117,7 +117,6 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
>  
>    nativeBuildInputs = nativeBuildInputs ++ [
>      cacert

iiuc cacert can be removed here as well?
