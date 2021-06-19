From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] truecrack: init at 3.6
Date: Sat, 19 Jun 2021 23:24:57 +0000
Message-ID: <127518.rc654852065@nixpkgs.nixlore.dev>
In-Reply-To: <127518.rc654851993@nixpkgs.nixlore.dev>
References: <127518@nixpkgs.nixlore.dev> <127518.rc654851993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127518#discussion_r654852065
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/truecrack/default.nix b/pkgs/tools/security/truecrack/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, gccStdenv, fetchFromGitLab, cudatoolkit

Yes, it fails with clang. And on MacOS Clang is the default stdenv.cc
