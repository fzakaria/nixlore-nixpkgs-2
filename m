From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Tue, 07 Jun 2022 02:25:22 +0000
Message-ID: <176331.rc890709488@nixpkgs.nixlore.dev>
In-Reply-To: <176331.rc890709137@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev> <176331.rc890709137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#discussion_r890709488
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -0,0 +1,44 @@
> +{ lib, python3Packages, aria2, mpv, nodejs, fetchFromGitHub }:
> +with python3Packages;

Be explicit on the Python extensions you are using.

It is bad practice to bring whole things explicitly into the expression.
