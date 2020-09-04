From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vsci: init at 7.0.12
Date: Fri, 04 Sep 2020 19:07:32 +0000
Message-ID: <97054.rc483801524@nixpkgs.nixlore.dev>
In-Reply-To: <97054.patch.fdefec4f3dd7@nixpkgs.nixlore.dev>
References: <97054@nixpkgs.nixlore.dev> <97054.patch.fdefec4f3dd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97054#discussion_r483801524
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/vcsi/default.nix b/pkgs/tools/video/vcsi/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, python3Packages, fetchFromGitHub, makeWrapper, ffmpeg }:

not actually needed
```suggestion
{ lib, python3Packages, fetchFromGitHub, makeWrapper, ffmpeg }:
```
