From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Mon, 23 Oct 2023 18:35:50 +0000
Message-ID: <256153.rc1369100098@nixpkgs.nixlore.dev>
In-Reply-To: <256153.rc1359840480@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev> <256153.rc1359840480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#discussion_r1369100098
X-GitHub-Login: lucasew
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

I explained a bit about the context of it's creation there.
