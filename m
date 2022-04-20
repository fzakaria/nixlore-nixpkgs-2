From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make stage3.{gmp,mpfr,mpc,isl} do what the comment says
Date: Wed, 20 Apr 2022 03:00:59 +0000
Message-ID: <169378.c1103421327@nixpkgs.nixlore.dev>
In-Reply-To: <169378@nixpkgs.nixlore.dev>
References: <169378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169378#issuecomment-1103421327
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ofborg failure came from:

```
/build/git-2.36.0/contrib/completion/git-completion.bash: line 410: compgen: command not found
```

I think this is unrelated to this PR, but I will investigate further...
