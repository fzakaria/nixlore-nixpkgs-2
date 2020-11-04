From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unknown setting 'extra-sandbox-paths'
Date: Wed, 04 Nov 2020 04:55:52 +0000
Message-ID: <102632.c721511496@nixpkgs.nixlore.dev>
In-Reply-To: <102632@nixpkgs.nixlore.dev>
References: <102632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102632#issuecomment-721511496
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I use 

nix. package = pkgs.nixUnstable;

I can't run even basic nix expressions

```
nix eval '(1 + 1)'
warning: unknown setting 'extra-sandbox-paths'
error: --- BadURL ---------------------------------------------------------------------- nix
'(1 + 1)' is not a valid URL
```
