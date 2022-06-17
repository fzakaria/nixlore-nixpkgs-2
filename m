From: "jacobtolar" <jacobtolar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groovy: 3.0.7 -> 3.0.11
Date: Fri, 17 Jun 2022 22:07:50 +0000
Message-ID: <178075.c1159264811@nixpkgs.nixlore.dev>
In-Reply-To: <178075@nixpkgs.nixlore.dev>
References: <178075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178075#issuecomment-1159264811
X-GitHub-Login: jacobtolar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test, I ran: 

```
$ NIX_PATH="nixpkgs=`pwd`" nix-shell -p groovy
[nix-shell]$ groovy -e 'printf("groovy=%s java=%s", GroovySystem.version, Runtime.version())'
groovy=3.0.11 java=17.0.3+7-LTS
```

from my local copy of this branch.
