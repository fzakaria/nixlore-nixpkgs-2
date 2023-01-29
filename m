From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: add nixosTests
Date: Sun, 29 Jan 2023 04:33:38 +0000
Message-ID: <213218.rc1089864849@nixpkgs.nixlore.dev>
In-Reply-To: <213218.patch.5b3ce4f78fe3@nixpkgs.nixlore.dev>
References: <213218@nixpkgs.nixlore.dev> <213218.patch.5b3ce4f78fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213218#discussion_r1089864849
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/octoprint.nix b/nixos/tests/octoprint.nix
> @@ -0,0 +1,61 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }:
> +
> +let
> +  apikey = "testapikey";
> +in
> +{
> +  name = "paperless";

Leftover from copy pasting?
