From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vivaldi: 5.4.2753.37 -> 5.4.2753.47
Date: Sat, 03 Sep 2022 19:17:16 +0000
Message-ID: <188192.rc962193341@nixpkgs.nixlore.dev>
In-Reply-To: <188192.rc962192207@nixpkgs.nixlore.dev>
References: <188192@nixpkgs.nixlore.dev> <188192.rc962192207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188192#discussion_r962193341
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
> @@ -20,11 +20,11 @@ let
>    vivaldiName = if isSnapshot then "vivaldi-snapshot" else "vivaldi";
>  in stdenv.mkDerivation rec {
>    pname = "vivaldi";
> -  version = "5.4.2753.37-1";
> +  version = "5.4.2753.47-1";

It does appear to be unused, if the past PRs are anything to go by. I'll fix the update script.
