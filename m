From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use remote $PATH in buildHostCmd
Date: Wed, 10 Feb 2021 22:40:28 +0000
Message-ID: <107684.c777083639@nixpkgs.nixlore.dev>
In-Reply-To: <107684@nixpkgs.nixlore.dev>
References: <107684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107684#issuecomment-777083639
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what does the path expansion, but it seems to work.

```console
$ ssh build01.nix-community.org env FOO='$HOSTNAME' env | grep FOO
FOO=nix-community-build01
```
