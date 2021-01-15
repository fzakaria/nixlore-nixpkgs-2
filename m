From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scponly: init at 4.8
Date: Fri, 15 Jan 2021 14:35:10 +0000
Message-ID: <109452.rc558346147@nixpkgs.nixlore.dev>
In-Reply-To: <109452.patch.cd0fa5ae4865@nixpkgs.nixlore.dev>
References: <109452@nixpkgs.nixlore.dev> <109452.patch.cd0fa5ae4865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109452#discussion_r558346147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/scponly/default.nix b/pkgs/shells/scponly/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, lib, pkgs, debugLevel ? 0 }:

Please replace pkgs with the packages.
