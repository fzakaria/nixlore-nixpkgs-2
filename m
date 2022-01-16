From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nordzy-icon-theme: init at unstable-2021-12-14
Date: Sun, 16 Jan 2022 13:36:08 +0000
Message-ID: <150488.rc785442375@nixpkgs.nixlore.dev>
In-Reply-To: <150488.rc785442253@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev> <150488.rc785442253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488#discussion_r785442375
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
> @@ -0,0 +1,56 @@
> +{ stdenvNoCC
> +, fetchFromGitHub
> +, lib
> +, gtk3

Use `jdupes` to replace duplicate files with hard links, considerable reducing the needed disk space. See below.
