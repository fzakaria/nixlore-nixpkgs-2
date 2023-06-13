From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 13 Jun 2023 21:01:48 +0000
Message-ID: <231951.rc1228693113@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1228368521@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1228368521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1228693113
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,67 @@
> [...]
> +, binutils-unwrapped
> +, sbsigntool
> +, rustPlatform
> +, fetchFromGitHub
> +, lib
> +}:
> +let
> +  uefiPkgs = import ../../../../. {

Isn't the question about reimporting nixpkgs at least for x86_64 Linux
orthogonal from aarch64 ?

But yes, I agree. I will check for AArch64 and I will report.
