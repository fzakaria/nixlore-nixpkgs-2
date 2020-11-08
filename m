From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-github: 4.0 -> 4.0.1
Date: Sun, 08 Nov 2020 17:56:55 +0000
Message-ID: <103099.rc519457201@nixpkgs.nixlore.dev>
In-Reply-To: <103099.rc519211687@nixpkgs.nixlore.dev>
References: <103099@nixpkgs.nixlore.dev> <103099.rc519211687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103099#discussion_r519457201
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-prefetch-github/default.nix b/pkgs/development/python-modules/nix-prefetch-github/default.nix
> @@ -15,11 +15,11 @@
> [...]
>    pname = "nix-prefetch-github";
> -  version = "4.0";
> +  version = "4.0.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-STUyMUCWAHfDA6dkpiOqSRBL3/tubedUbWa94Kp/764=";
> +    sha256 = "sha256-asfRohjOgYxMV/wprKvxUD328GVJQkAYnuAkE09kKgs=";

@expipiplus1 Understood. And don't get me wrong, I can put this in the PR no problem, but...

You see I was asking since the program in question does calculate checksums for github repositories intended to be used with nix. And currently it outputs hashes in the same formatting as the one in question in this PR. If the redundant 'sha256-' is the main problem then I don't really care too much. Should it be a standard for this repo that "we don't put sha256- in front of our hashes" then I would very much care. There could be other issues with this format that I wouldn't know about, e.g. compatibility issues with external tools.

I am not expecting an answer, but should you know about any of this it would be awesome if you would tell me.
