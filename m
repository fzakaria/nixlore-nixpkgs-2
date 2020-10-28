From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: super-productivity segfault
Date: Wed, 28 Oct 2020 22:14:31 +0000
Message-ID: <101883.c718239353@nixpkgs.nixlore.dev>
In-Reply-To: <101883@nixpkgs.nixlore.dev>
References: <101883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101883#issuecomment-718239353
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced the same issue on my box. I also tried updating the package to the latest upstream release (6.0.1) and got a similar crash on launch.

```
[mcgibbon@xps13:~/projects/nixpkgs/pkgs/applications/networking/super-productivity]$ result/bin/superproductivity 
{ enabled: null, showDevTools: false, mode: 'bottom' }
Trace/breakpoint trap (core dumped)
```
