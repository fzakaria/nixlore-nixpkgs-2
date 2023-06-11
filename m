From: "gilescope" <gilescope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: error: value is null while a Boolean was expected
Date: Sun, 11 Jun 2023 09:49:22 +0000
Message-ID: <234948.c1586095514@nixpkgs.nixlore.dev>
In-Reply-To: <234948@nixpkgs.nixlore.dev>
References: <234948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234948#issuecomment-1586095514
X-GitHub-Login: gilescope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated everything on unstable and home manager still says:
```
trace: warning: literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description.
error: value is null while a Boolean was expected

       at /nix/store/1wyk10p3rpa48pyn0kk8vf7526j2bp3s-nixos/nixos/pkgs/build-support/trivial-builders/default.nix:144:35:

          143|         passAsFile = [ "text" ];
          144|         meta = lib.optionalAttrs (executable && matches != null) {
```
