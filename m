From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] abseil-cpp: lock in provided vocabulary type
Date: Wed, 19 Oct 2022 08:26:06 +0000
Message-ID: <196718.rc999111069@nixpkgs.nixlore.dev>
In-Reply-To: <196718.patch.f3eca0342be2@nixpkgs.nixlore.dev>
References: <196718@nixpkgs.nixlore.dev> <196718.patch.f3eca0342be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196718#discussion_r999111069
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-dEYMPWpa3J9EqtCq3kubdUYJivNRTOKUpNDx3UC1IcQ=";
>    };
>  
> +  patches = [
> +    ./absl-string_view.patch

The patch should have a comment explaining its purpose.
