From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbimager: init at 1.0.8
Date: Tue, 30 Nov 2021 21:06:11 +0000
Message-ID: <147197.rc759659465@nixpkgs.nixlore.dev>
In-Reply-To: <147197.rc759556829@nixpkgs.nixlore.dev>
References: <147197@nixpkgs.nixlore.dev> <147197.rc759556829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147197#discussion_r759659465
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbimager/default.nix b/pkgs/tools/misc/usbimager/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv, fetchFromGitLab, pkg-config
> +, withLibui ? true, gtk3
> +, withUdisks ? false, udisks, glib

(If I understand the question correctly) Yes, udisks is linux-only, do I have to take care of that in this package?
