From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc10: build is not deterministic
Date: Fri, 12 Feb 2021 04:49:07 +0000
Message-ID: <108475.c777968476@nixpkgs.nixlore.dev>
In-Reply-To: <108475@nixpkgs.nixlore.dev>
References: <108475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108475#issuecomment-777968476
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[tom@tom:~/nixpkgs]$ nix-store --export /nix/store/4ivj91llaggp50pf19wwifjy4xzcpjr1-gcc-10.2.0 | md5sum -
ae2f324fc62893aa954741e75cb27051  -
```
yay?
