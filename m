From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma5: 5.22.5 -> 5.23.0
Date: Fri, 15 Oct 2021 12:45:07 +0000
Message-ID: <141670.rc729784330@nixpkgs.nixlore.dev>
In-Reply-To: <141670.patch.009738fd276c@nixpkgs.nixlore.dev>
References: <141670@nixpkgs.nixlore.dev> <141670.patch.009738fd276c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141670#discussion_r729784330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -36,11 +36,6 @@ mkDerivation {
>    patches = [
>      ./hwclock-path.patch
>      ./tzdir.patch
> -    # https://invent.kde.org/plasma/plasma-desktop/-/merge_requests/563
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
