From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetporch init at unstable-2023-10-16
Date: Fri, 20 Oct 2023 17:33:56 +0000
Message-ID: <258879.rc1367317113@nixpkgs.nixlore.dev>
In-Reply-To: <258879.rc1364999982@nixpkgs.nixlore.dev>
References: <258879@nixpkgs.nixlore.dev> <258879.rc1364999982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258879#discussion_r1367317113
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/jetporch/default.nix b/pkgs/tools/admin/jetporch/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchurl, openssl,
> +  pkg-config,
> +  writeText,
> +  ... }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "jetporch";
> +  version = "unstable-2023-11-18";

Done: d66749979e721343e7c86693d4490a98d213b9f8
