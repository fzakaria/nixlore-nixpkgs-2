From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Thu, 24 Jun 2021 16:03:47 +0000
Message-ID: <127736.c867762615@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-867762615
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next error is
```
source '/nix/store/kxw6q8v6isaqjm702d71n2421cxamq68-make-symlinks-relative.sh'
+ '[' -f '/nix/store/ajiadjpmg3mhqywbb1hlcaly9bajki55-xz-5.2.5-bin' ']'
  fixupOutputHooks+=(_makeSymlinksRelative)
  ^~~~~~~~~~~~~~~~~~
/nix/store/kxw6q8v6isaqjm702d71n2421cxamq68-make-symlinks-relative.sh:1: fatal: Undefined variable 'fixupOutputHooks'
```

Same idea, define it early on and see the next error.
