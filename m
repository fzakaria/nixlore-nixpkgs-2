From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2: init at unstable 2021-11-30
Date: Sun, 14 Nov 2021 23:21:14 +0000
Message-ID: <124000.rc748927134@nixpkgs.nixlore.dev>
In-Reply-To: <124000@nixpkgs.nixlore.dev>
References: <124000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124000#discussion_r748927134
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/default.nix b/pkgs/development/compilers/open-watcom/default.nix
> @@ -0,0 +1,147 @@
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +
> +, withDocs ? false
> +, dosbox
> +, ghostscript
> +, withGUI ? false

Been afew months since I looked at these, I may have to go back and figure out which files they create, what their size & time impact is etc.
