From: "wlib" <wlib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audacity: 2.4.2 -> 3.0.2
Date: Tue, 04 May 2021 02:11:23 +0000
Message-ID: <121623.rc625472184@nixpkgs.nixlore.dev>
In-Reply-To: <121623.patch.49cfef8c6913@nixpkgs.nixlore.dev>
References: <121623@nixpkgs.nixlore.dev> <121623.patch.49cfef8c6913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121623#discussion_r625472184
X-GitHub-Login: wlib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -53,6 +54,19 @@ stdenv.mkDerivation rec {
>      sha256 = "035qq2ff16cdl2cb9iply2bfjmhfl1dpscg79x6c9l0i9m8k41zj";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/audacity/audacity/commit/007852e51fcbb5f1f359d112f28b8984a604dac6.patch";

Should this be audacity/audacity as it is now, or serebit/audacity?
