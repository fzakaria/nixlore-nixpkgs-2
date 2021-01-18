From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-fever: Init at 2.2.0
Date: Mon, 18 Jan 2021 19:33:34 +0000
Message-ID: <106493.rc559763571@nixpkgs.nixlore.dev>
In-Reply-To: <106493.patch.a74567154a8f@nixpkgs.nixlore.dev>
References: <106493@nixpkgs.nixlore.dev> <106493.patch.a74567154a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106493#discussion_r559763571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tt-rss/plugin-fever/default.nix b/pkgs/servers/tt-rss/plugin-fever/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, ... }: stdenv.mkDerivation rec {
> +  pname = "tt-rss-plugin-fever";

```suggestion
{ stdenv, fetchFromGitHub }:

stdenv.mkDerivation rec {
  pname = "tt-rss-plugin-fever";
```
