From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: 2.36.1 -> 2.36.2
Date: Sat, 03 Apr 2021 19:04:56 +0000
Message-ID: <117741.rc606698910@nixpkgs.nixlore.dev>
In-Reply-To: <117741.rc606412985@nixpkgs.nixlore.dev>
References: <117741@nixpkgs.nixlore.dev> <117741.rc606412985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117741#discussion_r606698910
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -71,6 +66,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://www.kernel.org/pub/linux/utils/util-linux/";
>      description = "A set of system utilities for Linux";
> +    changelog = "https://mirrors.edge.kernel.org/pub/linux/utils/util-linux/v${lib.versions.majorMinor version}/v${version}-ReleaseNotes";
>      license = licenses.gpl2; # also contains parts under more permissive licenses

I suppose so, but I'd have to defer to someone else. I don't have any experience with multi-licenses for Nix derivations.
