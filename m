From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Wed, 13 Sep 2023 01:37:56 +0000
Message-ID: <253876.c1716804466@nixpkgs.nixlore.dev>
In-Reply-To: <253876@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#issuecomment-1716804466
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And FWIW it's now in my personal config repo, so I can eat my own dog foo^W^W NixOS module:
```terminal
❯ sudo id
uid=0(root) gid=0(root) groups=0(root)

❯ sudo -i
[root@fluorine:~]#
logout

❯ sudo --version
sudo-rs 0.2.0
```

I'll also need to do something about `su`, since `sudo-rs` also ships an implementation of it, but not in this PR, and most likely not... at almost 4am.  >_>'
