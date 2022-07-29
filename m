From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 6.1.34 -> 6.1.36
Date: Fri, 29 Jul 2022 14:42:28 +0000
Message-ID: <183280.rc933344602@nixpkgs.nixlore.dev>
In-Reply-To: <183280.patch.0426ccf7845d@nixpkgs.nixlore.dev>
References: <183280@nixpkgs.nixlore.dev> <183280.patch.0426ccf7845d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183280#discussion_r933344602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -98,15 +98,6 @@ in stdenv.mkDerivation {
>      ./qtx11extras.patch
>      # https://github.com/NixOS/nixpkgs/issues/123851
>      ./fix-audio-driver-loading.patch
> -    # NOTE: both patches below should be removed when updating to 6.1.35
> -    # https://www.virtualbox.org/ticket/20914#comment:15
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
