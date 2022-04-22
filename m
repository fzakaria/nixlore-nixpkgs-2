From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubihsm-connector: init at 3.0.2
Date: Fri, 22 Apr 2022 10:31:20 +0000
Message-ID: <169682.rc856074734@nixpkgs.nixlore.dev>
In-Reply-To: <169682.rc855954572@nixpkgs.nixlore.dev>
References: <169682@nixpkgs.nixlore.dev> <169682.rc855954572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169682#discussion_r856074734
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-connector/default.nix b/pkgs/tools/security/yubihsm-connector/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, libusb, buildGo117Module, fetchFromGitHub, pkg-config }:
> +
> +buildGo117Module rec {

This package is explicitly old and never going to move past 1.17, so I may as well plan ahead and keep it that way, because it'll just break in future otherwise.
