From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Sat, 16 Oct 2021 18:23:39 +0000
Message-ID: <139657.rc730296403@nixpkgs.nixlore.dev>
In-Reply-To: <139657.patch.d142f31c2e51@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev> <139657.patch.d142f31c2e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#discussion_r730296403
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
