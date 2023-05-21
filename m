From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: Fix bug with OpenSSL 3
Date: Sun, 21 May 2023 21:46:49 +0000
Message-ID: <233300.rc1199832577@nixpkgs.nixlore.dev>
In-Reply-To: <233300.patch.d303f93c8b5f@nixpkgs.nixlore.dev>
References: <233300@nixpkgs.nixlore.dev> <233300.patch.d303f93c8b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233300#discussion_r1199832577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -23,6 +23,7 @@ let
>      patches = [
>        ./0001-BUILD-crypto-Migrate-to-OpenSSL-3.0-compatible-API.patch
>        ./0002-FIX-positional-audio-Force-8-bytes-alignment-for-CCa.patch
> +      ./0003-FIX-crypto-Sharing-EVP-context-between-threads-crush.patch

Why are we vendoring the patch if it cleanly applies from upstream?
