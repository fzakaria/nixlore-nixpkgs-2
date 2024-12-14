From: "jarrodsfarrell" <jarrodsfarrell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginxModules: some modules fail to build
Date: Sat, 14 Dec 2024 20:48:02 +0000
Message-ID: <90702.c2543340594@nixpkgs.nixlore.dev>
In-Reply-To: <90702@nixpkgs.nixlore.dev>
References: <90702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90702#issuecomment-2543340594
X-GitHub-Login: jarrodsfarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use `pkgs.nginxModules.set-misc` on `24.05` fails with
```
error: ngx_devel_kit is required to build ngx_set_misc; please put it before ngx_set_misc.
```
Same as @mmahut
