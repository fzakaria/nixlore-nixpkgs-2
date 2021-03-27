From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: be explicit on whether it is python2 or python3 that is used
Date: Sat, 27 Mar 2021 23:32:46 +0000
Message-ID: <117593.rc602805244@nixpkgs.nixlore.dev>
In-Reply-To: <117593.rc602448836@nixpkgs.nixlore.dev>
References: <117593@nixpkgs.nixlore.dev> <117593.rc602448836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117593#discussion_r602805244
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiwix/default.nix b/pkgs/applications/misc/kiwix/default.nix
> @@ -105,5 +105,6 @@ stdenv.mkDerivation rec {
>      knownVulnerabilities = [
>        "CVE-2015-1032"
>      ];
> +    broken = true; # marked broken at 2020-03-26

Because it's broken right now. Fix in #117851
