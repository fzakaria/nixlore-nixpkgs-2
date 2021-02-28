From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Sun, 28 Feb 2021 01:09:02 +0000
Message-ID: <114523.rc584213350@nixpkgs.nixlore.dev>
In-Reply-To: <114523.rc584151281@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev> <114523.rc584151281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#discussion_r584213350
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +# Optional runtime libraries
> +# TODO: Enable guiSupport by default once it's more than just a stub
> +# TODO: Add nbdSupport, requires packaging libndb
> +, guiSupport ? false, tcl, tcllib, tk
> +, miSupport ? true, json_c
> +, textStylingSupport ? true
> +
> +# Test libraries

That's kind of an exaggerated example. The comments were meant to categorize the dependencies, but I get what you were trying to say, so I'll remove them.
