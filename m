From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubevpn: init at 1.1.34
Date: Wed, 19 Jul 2023 23:05:31 +0000
Message-ID: <244421.rc1268764542@nixpkgs.nixlore.dev>
In-Reply-To: <244421.patch.5a3eb10245e6@nixpkgs.nixlore.dev>
References: <244421@nixpkgs.nixlore.dev> <244421.patch.5a3eb10245e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244421#discussion_r1268764542
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubevpn/default.nix b/pkgs/applications/networking/cluster/kubevpn/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, buildGoModule, fetchFromGitHub }:

stdenv does not seem to be used, so it can be removed.
