From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Wed, 25 Oct 2023 13:54:18 +0000
Message-ID: <260240.rc1371805848@nixpkgs.nixlore.dev>
In-Reply-To: <260240.patch.614e7213777c@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.patch.614e7213777c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1371805848
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seclists/package.nix b/pkgs/by-name/se/seclists/package.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenvNoCC
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "seclists";
> +  version = "unstable-2023-08-15";

This isn't really unstable though. It has versioning: https://github.com/danielmiessler/SecLists/releases/tag/2023.2.

Maybe do the bugfix release thing in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming if you believe it's too old?
