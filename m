From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aeolus: 0.9.8 -> 0.9.9
Date: Wed, 01 Jul 2020 19:53:22 +0000
Message-ID: <91893.r441155080@nixpkgs.nixlore.dev>
In-Reply-To: <91893@nixpkgs.nixlore.dev>
References: <91893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91893#pullrequestreview-441155080
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not working out of the box.

```haskell
user@local ~ $ id
uid=1000(user) gid=100(users) groups=100(users),1(wheel),17(audio),67(libvirtd)
user@local ~ $ /nix/store/rdf9v19j1zn8y247qj13bf7a1m51kgrs-aeolus-0.9.9/bin/aeolus -A
Warning: memory lock failed.
Error: can't connect to ALSA.
```
