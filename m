From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottom: init at 0.4.7
Date: Wed, 30 Sep 2020 04:57:35 +0000
Message-ID: <99126.rc497243059@nixpkgs.nixlore.dev>
In-Reply-To: <99126.patch.f4ede1e1ba06@nixpkgs.nixlore.dev>
References: <99126@nixpkgs.nixlore.dev> <99126.patch.f4ede1e1ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99126#discussion_r497243059
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bottom/default.nix b/pkgs/tools/system/bottom/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, rustPlatform }:

```suggestion
{ stdenv, fetchFromGitHub, rustPlatform, darwin }:
```
