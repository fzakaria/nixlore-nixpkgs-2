From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lookatme: init at 2.3.2
Date: Sun, 03 Apr 2022 17:34:07 +0000
Message-ID: <158323.rc841254217@nixpkgs.nixlore.dev>
In-Reply-To: <158323.rc802702862@nixpkgs.nixlore.dev>
References: <158323@nixpkgs.nixlore.dev> <158323.rc802702862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158323#discussion_r841254217
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lookatme/default.nix b/pkgs/tools/misc/lookatme/default.nix
> @@ -0,0 +1,57 @@
> +{ lib, python3, fetchFromGitHub }:
> +
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      self = py;
> +      # use click 7
> +      click = self.callPackage ../../../development/python2-modules/click/default.nix { };

@06kellyjac it's been about two months since I created the issue but got no response at all. What should I do?
Should I forget about that and try the first option of `click v7` with `python3`?
