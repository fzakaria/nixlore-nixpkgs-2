From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxlr-utility: init at 0.12.6 (fixes #243701)
Date: Sat, 19 Aug 2023 12:07:30 +0000
Message-ID: <249860.rc1299178672@nixpkgs.nixlore.dev>
In-Reply-To: <249860.rc1299177251@nixpkgs.nixlore.dev>
References: <249860@nixpkgs.nixlore.dev> <249860.rc1299177251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249860#discussion_r1299178672
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/goxlr-utility/default.nix b/pkgs/tools/audio/goxlr-utility/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "goxlr-utility";
> +  version = "v0.12.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "GoXLR-on-Linux";
> +    repo = pname;

Assuming that you mean that we'd prefer writing the repo name explicitly? Changed it now.
