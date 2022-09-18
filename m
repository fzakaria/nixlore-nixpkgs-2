From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: init at 2.16.0
Date: Sun, 18 Sep 2022 19:28:44 +0000
Message-ID: <191560.c1250371765@nixpkgs.nixlore.dev>
In-Reply-To: <191560@nixpkgs.nixlore.dev>
References: <191560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191560#issuecomment-1250371765
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's really strange, how build works for me...
And here is resulting path:
```
$ /nix/store/4qv5i1zp3mr3i5ljyc6zjh0ij6aw6dm8-kluctl-2.14.1/bin/kluctl list-images
✓ Your kluctl version is up-to-date
✓ Loading kluctl project
✗ invalid configuration: no configuration has been provided, try setting KUBERNETES_MASTER environment variable
```
Result of `nixpkgs-review pr 191560` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kluctl
