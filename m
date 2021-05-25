From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wooting: add xinput support
Date: Tue, 25 May 2021 13:40:24 +0000
Message-ID: <105370.rc638798147@nixpkgs.nixlore.dev>
In-Reply-To: <105370.rc635516757@nixpkgs.nixlore.dev>
References: <105370@nixpkgs.nixlore.dev> <105370.rc635516757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105370#discussion_r638798147
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wooting-xinput-udev-rules/default.nix b/pkgs/os-specific/linux/wooting-xinput-udev-rules/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wooting-xinput-udev-rules";
> +  version = "20201129";
> +
> +  # Source: https://wooting.helpscoutdocs.com/article/83-guide-configuring-xinput-support-for-the-wootings-under-linux
> +  src = [ ./wooting-xinput.rules ];

I've left the rules in a separate file for now, and have added some new rules that were added (for new keyboard models) since this PR was made.
