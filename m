From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8proc: enable tests
Date: Tue, 15 Dec 2020 10:33:19 +0000
Message-ID: <96089.rc543228478@nixpkgs.nixlore.dev>
In-Reply-To: <96089.patch.d9aed71a3887@nixpkgs.nixlore.dev>
References: <96089@nixpkgs.nixlore.dev> <96089.patch.d9aed71a3887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96089#discussion_r543228478
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/utf8proc/default.nix b/pkgs/development/libraries/utf8proc/default.nix
> @@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DBUILD_SHARED_LIBS=ON"
> +    "-DUTF8PROC_ENABLE_TESTING=ON"

doCheck  = true is the default so no need to add it probably but DUTF8PROC_ENABLE_TESTING could be enabled depending on doCheck
