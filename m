From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Tue, 02 Feb 2021 17:52:00 +0000
Message-ID: <110512.rc568808889@nixpkgs.nixlore.dev>
In-Reply-To: <110512.rc563283212@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev> <110512.rc563283212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#discussion_r568808889
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
> @@ -8,10 +8,14 @@ let
>        inherit Agda self;
>        inherit (pkgs.haskellPackages) ghcWithPackages;
>      }) withPackages mkDerivation;
> -  in {
> +  in rec {

Not rec anymore.
