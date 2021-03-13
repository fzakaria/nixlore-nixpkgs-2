From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgx: init at unstable-2021-03-13
Date: Sat, 13 Mar 2021 22:53:45 +0000
Message-ID: <116244.rc593811590@nixpkgs.nixlore.dev>
In-Reply-To: <116244.rc593811401@nixpkgs.nixlore.dev>
References: <116244@nixpkgs.nixlore.dev> <116244.rc593811401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116244#discussion_r593811590
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kgx/default.nix b/pkgs/applications/terminal-emulators/kgx/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, wrapGAppsHook
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "kgx";
> +  version = "unstable-2021-03-12";
> +
> +  src = fetchgit {

Ah cool, just checked and I didn't know `fetchFromGitLab` supported self-hosted instances.
