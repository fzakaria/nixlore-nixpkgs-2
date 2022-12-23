From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotspot: 1.3.0 -> 1.4.0
Date: Fri, 23 Dec 2022 23:59:16 +0000
Message-ID: <206639.rc1056692400@nixpkgs.nixlore.dev>
In-Reply-To: <206639.patch.d611eb737ab3@nixpkgs.nixlore.dev>
References: <206639@nixpkgs.nixlore.dev> <206639.patch.d611eb737ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206639#discussion_r1056692400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
> @@ -36,12 +37,13 @@ mkDerivation rec {
>      extra-cmake-modules
>    ];
>    buildInputs = [
> -    elfutils
> +    (elfutils.override { enableDebuginfod = true; })

This needs a short comment.
