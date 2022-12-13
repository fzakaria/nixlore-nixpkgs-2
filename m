From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustPackage: remove git from nativeBuildInputs
Date: Tue, 13 Dec 2022 18:28:48 +0000
Message-ID: <205809.rc1047576569@nixpkgs.nixlore.dev>
In-Reply-To: <205809.rc1046472043@nixpkgs.nixlore.dev>
References: <205809@nixpkgs.nixlore.dev> <205809.rc1046472043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205809#discussion_r1047576569
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -117,7 +117,6 @@ stdenv.mkDerivation ((removeAttrs args [ "depsExtraArgs" "cargoUpdateHook" "carg
>  
>    nativeBuildInputs = nativeBuildInputs ++ [
>      cacert

I've moved it to buildInputs. I can't gauge whether removing it is a good idea or not. If you think it can, please go ahead and remove it in another PR.
