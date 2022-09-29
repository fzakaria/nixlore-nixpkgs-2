From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.8.0 -> 8.9.4
Date: Thu, 29 Sep 2022 00:42:42 +0000
Message-ID: <192750.c1261609630@nixpkgs.nixlore.dev>
In-Reply-To: <192750@nixpkgs.nixlore.dev>
References: <192750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192750#issuecomment-1261609630
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use the built-in ssh key signing feature for git:
```zsh
$ /nix/store/g2dsfb8viffa6h225y9lkg05am3bihf6-1password-8.9.4/share/1password/op-ssh-sign
zsh: no such file or directory: /nix/store/g2dsfb8viffa6h225y9lkg05am3bihf6-1password-8.9.4/share/1password/op-ssh-sign
```

Using `ls` the executable is indeed there.
