From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.5.2 -> 4.5.4
Date: Tue, 26 Oct 2021 14:12:30 +0000
Message-ID: <143016.rc736587816@nixpkgs.nixlore.dev>
In-Reply-To: <143016.patch.40d66ee2cc86@nixpkgs.nixlore.dev>
References: <143016@nixpkgs.nixlore.dev> <143016.patch.40d66ee2cc86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143016#discussion_r736587816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -219,11 +219,6 @@ stdenv.mkDerivation {
>    # Ensures that we use the system OpenEXR rather than the vendored copy of the source included with OpenCV.
>    patches = [
>      ./cmake-don-t-use-OpenCVFindOpenEXR.patch
> -    # Fix usage of deprecated version of protobuf' SetTotalBytesLimit. Remove with the next release.
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
