From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: point bootstrap sources to tarballs.nixos.org
Date: Thu, 18 May 2023 08:57:46 +0000
Message-ID: <232576.rc1197577227@nixpkgs.nixlore.dev>
In-Reply-To: <232576.patch.cede8c0f3bb6@nixpkgs.nixlore.dev>
References: <232576@nixpkgs.nixlore.dev> <232576.patch.cede8c0f3bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232576#discussion_r1197577227
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
> @@ -27,8 +26,8 @@ rec {
>    # To build see `make-bootstrap-sources.nix`
>    src = import <nix/fetchurl.nix> {
>      inherit name;
> -    url = "https://github.com/emilytrau/bootstrap-tools-nar-mirror/releases/download/2023-05-02/${name}.nar.xz";
> -    hash = "sha256-ZRG0k49MxL1UTZhuMTvPoEprdSpJRNVy8QhLE6k+etg=";
> +    url = "https://github.com/emilytrau/bootstrap-tools-nar-mirror/releases/download/2023-05-18/${name}.nar.xz";

is replacing this with a `tarballs.nixos.org` address to be a follow up PR after `minimal-bootstrap-sources` is in all-packages?
