From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Sun, 15 Oct 2023 09:21:51 +0000
Message-ID: <256153.rc1359840480@nixpkgs.nixlore.dev>
In-Reply-To: <256153.patch.b379d66960b8@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.patch.b379d66960b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1359840480
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/runinmkshell.section.md b/doc/builders/special/runinmkshell.section.md
> @@ -0,0 +1,64 @@
> +# pkgs.runInMkShell {#sec-pkgs-runInMkShell}
> +
> +`pkgs.runInMkShell` is a function that generates a wrapper script that
> +receives the command to be run as arguments and then run it inside a special
> +environment created with [`mkShell`](#sec-pkgs-mkShell).

Best to describe in terms of what it does. Something about a wrapper script that provides an environment similar to what Nix and stdenv provide.
