From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc-scripts: 2021-03-21 -> 2021-09-24
Date: Mon, 08 Nov 2021 14:01:17 +0000
Message-ID: <144002.rc744750971@nixpkgs.nixlore.dev>
In-Reply-To: <144002.patch.8c0bacae4f34@nixpkgs.nixlore.dev>
References: <144002@nixpkgs.nixlore.dev> <144002.patch.8c0bacae4f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144002#discussion_r744750971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpnc-scripts/default.nix b/pkgs/tools/networking/vpnc-scripts/default.nix
> @@ -5,11 +5,11 @@
>  
>  stdenv.mkDerivation {
>    pname = "vpnc-scripts";
> -  version = "unstable-2021-03-21";
> +  version = "unstable-2021-09-24";
>    src = fetchgit {

This should use fetchFromGitLab.
