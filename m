From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datalad: 0.16.5 -> 0.18.3; unbreak
Date: Mon, 24 Apr 2023 03:47:42 +0000
Message-ID: <226027.c1519343386@nixpkgs.nixlore.dev>
In-Reply-To: <226027@nixpkgs.nixlore.dev>
References: <226027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226027#issuecomment-1519343386
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 226027` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- datalad
- datalad.dist
- python310Packages.looseversion
- python310Packages.looseversion.dist
- python311Packages.looseversion
- python311Packages.looseversion.dist

I got an error running
```
$ datalad create -c text2git DataLad-101
[ERROR  ] No module named 'pkg_resources'
```
