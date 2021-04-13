From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimiv-qt: init at 0.8.0
Date: Tue, 13 Apr 2021 13:42:02 +0000
Message-ID: <114507.rc612458542@nixpkgs.nixlore.dev>
In-Reply-To: <114507.rc610081176@nixpkgs.nixlore.dev>
References: <114507@nixpkgs.nixlore.dev> <114507.rc610081176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114507#discussion_r612458542
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vimiv-qt/default.nix b/pkgs/applications/graphics/vimiv-qt/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, python39Packages

`python3.pkgs.py3exiv2` is broken on 20.09, but I guess this does not matter here. It works on `master`, and `unstable`.

I hope it works :)!
