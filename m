From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retry: init at 1.04
Date: Tue, 18 May 2021 06:33:11 +0000
Message-ID: <123413.rc634083453@nixpkgs.nixlore.dev>
In-Reply-To: <123413.patch.30d19f22e2be@nixpkgs.nixlore.dev>
References: <123413@nixpkgs.nixlore.dev> <123413.patch.30d19f22e2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123413#discussion_r634083453
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/retry/default.nix b/pkgs/tools/system/retry/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, libtool, automake, autoconf, which, txt2man }:

Usually everything is indented by two spaces in nixpkgs, but i don't know if that's a PR blocker.

You can use nixpkgs-fmt to format this for you, it'll save you a lot of time
