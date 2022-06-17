From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] meson: 0.61.2 -> 0.63.0
Date: Fri, 17 Jun 2022 20:05:14 +0000
Message-ID: <171069.rc900471713@nixpkgs.nixlore.dev>
In-Reply-To: <171069.patch.176f8435f7d8@nixpkgs.nixlore.dev>
References: <171069@nixpkgs.nixlore.dev> <171069.patch.176f8435f7d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171069#discussion_r900471713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -58,17 +52,6 @@ python3.pkgs.buildPythonApplication rec {
>      # unsandboxed non-NixOS builds, see:
>      # https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-711051774
>      ./boost-Do-not-add-system-paths-on-nix.patch
> -
> -    # https://github.com/mesonbuild/meson/pull/9841
> -    # cross-compilation fix
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
