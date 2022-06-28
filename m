From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Tue, 28 Jun 2022 21:16:24 +0000
Message-ID: <173484.rc908959152@nixpkgs.nixlore.dev>
In-Reply-To: <173484.patch.b0f641840bfb@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.patch.b0f641840bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r908959152
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
> @@ -1,10 +1,11 @@
> -{ config, lib, stdenv, fetchFromGitHub
> +{ pkgs, lib, config, clangStdenv, fetchFromGitHub

`pkgs` not used by anything.
