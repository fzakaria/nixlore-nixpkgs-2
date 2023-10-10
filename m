From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: use buildGo119Module
Date: Tue, 10 Oct 2023 18:52:53 +0000
Message-ID: <259865.rc1353165058@nixpkgs.nixlore.dev>
In-Reply-To: <259865.patch.08da911795b3@nixpkgs.nixlore.dev>
References: <259865@nixpkgs.nixlore.dev> <259865.patch.08da911795b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259865#discussion_r1353165058
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/default.nix b/pkgs/tools/networking/ssl-proxy/default.nix
> @@ -1,6 +1,6 @@
> -{ lib, buildGo118Module, fetchFromGitHub }:
> +{ lib, buildGoModule, fetchFromGitHub}:

Shouldn't there be a space between `fetchFromGithub` and `}`? Sorry for being picky. :confused:
