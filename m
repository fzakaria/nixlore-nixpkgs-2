From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-adblock: init at 1.4
Date: Tue, 13 Apr 2021 22:01:09 +0000
Message-ID: <119367.rc612804541@nixpkgs.nixlore.dev>
In-Reply-To: <119367.patch.ba556122ca13@nixpkgs.nixlore.dev>
References: <119367@nixpkgs.nixlore.dev> <119367.patch.ba556122ca13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119367#discussion_r612804541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/spotify-adblock.nix b/pkgs/applications/audio/spotify/spotify-adblock.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +{ pkgs, lib, stdenv, fetchFromGitHub, fetchFromBitbucket }:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "spotify-adblock";
> +  version = "1.4";
> +  name = "${pname}-${version}";

```suggestion
stdenv.mkDerivation rec {
  pname = "spotify-adblock";
  version = "1.4";
```
