From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: fix src
Date: Tue, 17 Nov 2020 16:09:12 +0000
Message-ID: <104058.rc525285202@nixpkgs.nixlore.dev>
In-Reply-To: <104058.patch.fe1a36fe5b6b@nixpkgs.nixlore.dev>
References: <104058@nixpkgs.nixlore.dev> <104058.patch.fe1a36fe5b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104058#discussion_r525285202
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,9 +1,9 @@
> -{ stdenv, fetchFromGitHub, fetchpatch }:
> +{ stdenv, fetchFromGitLab, fetchpatch }:
>  
>  stdenv.mkDerivation {
>    name = "aacgain-1.9.0";

```suggestion
stdenv.mkDerivation rec {
  pname = "aacgain";
  version = "1.9.0";
```
