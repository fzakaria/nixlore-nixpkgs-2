From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 0.1.0
Date: Tue, 01 Mar 2022 17:24:00 +0000
Message-ID: <151479.rc816986412@nixpkgs.nixlore.dev>
In-Reply-To: <151479.patch.8547a003aab9@nixpkgs.nixlore.dev>
References: <151479@nixpkgs.nixlore.dev> <151479.patch.8547a003aab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151479#discussion_r816986412
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,39 @@
> +{ pkgs, lib, fetchFromGitHub, rustPlatform }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "psst";
> +  version = "0.1.0";

`psst` doesn't have any official release yet: https://github.com/jpochyla/psst/releases

What version would be best to use for the nix expression? Start with `0.0.0`?
