From: "jbuchermn" <jbuchermn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Submit/newm
Date: Mon, 03 Jan 2022 08:52:30 +0000
Message-ID: <153264.rc777351027@nixpkgs.nixlore.dev>
In-Reply-To: <153264.rc777262075@nixpkgs.nixlore.dev>
References: <153264@nixpkgs.nixlore.dev> <153264.rc777262075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153264#discussion_r777351027
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywm/default.nix b/pkgs/development/python-modules/pywm/default.nix
> @@ -0,0 +1,90 @@
> +{ lib,
> +fetchFromGitHub,
> +python3Packages,

I tried to adjust the import handling accordingly (also looking at other python packages)
