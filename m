From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: enable AOT native-comp for emacs lisp
Date: Wed, 05 Oct 2022 15:55:07 +0000
Message-ID: <194281.c1268621917@nixpkgs.nixlore.dev>
In-Reply-To: <194281@nixpkgs.nixlore.dev>
References: <194281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194281#issuecomment-1268621917
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there? 

Indeed, there are many packages like mu4e.

```console
rg emacs -t nix --glob '!pkgs/applications/editors/emacs' --glob '
!pkgs/build-support/emacs' --glob '!nixos' --glob '!test'
```

I am working on it.
