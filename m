From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] semiphemeral: init at 0.6
Date: Sun, 25 Apr 2021 21:35:30 +0000
Message-ID: <120619.rc619882128@nixpkgs.nixlore.dev>
In-Reply-To: <120619.rc619874574@nixpkgs.nixlore.dev>
References: <120619@nixpkgs.nixlore.dev> <120619.rc619874574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120619#discussion_r619882128
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/social/twitter/semiphemeral/default.nix b/pkgs/tools/social/twitter/semiphemeral/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, buildPythonApplication
> +, fetchPypi
> +, click
> +, sqlalchemy
> +, flask
> +, tweepy
> +, colorama
> +}:

See the newest review for how to do it.
