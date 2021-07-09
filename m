From: "ericr3r" <ericr3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwup needs update to version 1.8.4
Date: Fri, 09 Jul 2021 14:58:15 +0000
Message-ID: <129709.c877249652@nixpkgs.nixlore.dev>
In-Reply-To: <129709@nixpkgs.nixlore.dev>
References: <129709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129709#issuecomment-877249652
X-GitHub-Login: ericr3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff  I'm new to nix but I was able to get the following to work on Ubuntu 20.04

```
$ nix-channel --add https://github.com/fabaff/nixpkgs/archive/bump-fwup.tar.gz fwup
$ nix-channel --update
$ nix-env --install fwup-1.8.4`
```

Thanks for the quick turnaround
