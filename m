From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timeline: init at 2.4.0
Date: Sat, 01 May 2021 20:14:10 +0000
Message-ID: <120453.rc624559509@nixpkgs.nixlore.dev>
In-Reply-To: <120453.rc624535669@nixpkgs.nixlore.dev>
References: <120453@nixpkgs.nixlore.dev> <120453.rc624535669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120453#discussion_r624559509
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timeline/default.nix b/pkgs/applications/office/timeline/default.nix
> @@ -0,0 +1,90 @@
> +{ lib
> +, fetchurl
> +, python3Packages
> +, python3

it is used in `${python3.interpreter} tools/execute-specs.py` in `checkPhase`

`${python3Packages.interpreter}` does not work:

> error: attribute 'interpreter' missing

what should i do?
