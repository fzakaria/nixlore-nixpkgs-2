From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssl-proxy: use buildGo119Module
Date: Tue, 10 Oct 2023 22:53:24 +0000
Message-ID: <259865.rc1353557462@nixpkgs.nixlore.dev>
In-Reply-To: <259865.rc1353165058@nixpkgs.nixlore.dev>
References: <259865@nixpkgs.nixlore.dev> <259865.rc1353165058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259865#discussion_r1353557462
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ssl-proxy/default.nix b/pkgs/tools/networking/ssl-proxy/default.nix
> @@ -1,6 +1,6 @@
> -{ lib, buildGo118Module, fetchFromGitHub }:
> +{ lib, buildGoModule, fetchFromGitHub}:

good catch, fixed :)
