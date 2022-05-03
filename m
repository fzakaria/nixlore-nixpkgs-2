From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbimager: init at 1.0.8
Date: Tue, 03 May 2022 11:07:53 +0000
Message-ID: <147197.rc863670818@nixpkgs.nixlore.dev>
In-Reply-To: <147197.rc759556829@nixpkgs.nixlore.dev>
References: <147197@nixpkgs.nixlore.dev> <147197.rc759556829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147197#discussion_r863670818
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbimager/default.nix b/pkgs/tools/misc/usbimager/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv, fetchFromGitLab, pkg-config
> +, withLibui ? true, gtk3
> +, withUdisks ? false, udisks, glib

yes

found this example. not sure if that's the best practice, but looks like it could work https://github.com/NixOS/nixpkgs/commit/8ca70e358d8836c66153e85db2aee4a0fd44fd21
