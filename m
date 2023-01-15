From: "pinn3" <pinn3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging requests: acxi
Date: Sun, 15 Jan 2023 17:55:29 +0000
Message-ID: <210939.c1383212482@nixpkgs.nixlore.dev>
In-Reply-To: <210939@nixpkgs.nixlore.dev>
References: <210939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210939#issuecomment-1383212482
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be pretty easy to package, as [it only depends on perl](https://github.com/smxi/acxi/blob/stable/README.txt#L287-L293):

> For backward compatibility, acxi requires only Perl 5.010 (or newer), so it 
should run on anything. Several features (copy, make directory, find files) were 
moved from *nix commands to Perl native commands in version 3, which should make 
acxi fully platform agnostic.

I think it's just a matter of downloading the man page and the script itself, then replacing the shebang in it
