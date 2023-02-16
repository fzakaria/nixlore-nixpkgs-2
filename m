From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokyo-night-gtk: init at 2023.01.17
Date: Thu, 16 Feb 2023 01:01:13 +0000
Message-ID: <216098.rc1107899947@nixpkgs.nixlore.dev>
In-Reply-To: <216098.patch.0e36d95426fd@nixpkgs.nixlore.dev>
References: <216098@nixpkgs.nixlore.dev> <216098.patch.0e36d95426fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216098#discussion_r1107899947
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/tokyo-night-gtk/default.nix b/pkgs/data/themes/tokyo-night-gtk/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +, gnome-themes-extra

You should also remove the now unused param. And please squash the fixup commits.
