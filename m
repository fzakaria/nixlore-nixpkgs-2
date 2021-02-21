From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing relies on insecure version of go
Date: Sun, 21 Feb 2021 15:00:46 +0000
Message-ID: <113906.c782871410@nixpkgs.nixlore.dev>
In-Reply-To: <113906@nixpkgs.nixlore.dev>
References: <113906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113906#issuecomment-782871410
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm getting the same issue on release actually:

[error.txt](https://github.com/NixOS/nixpkgs/files/6017924/error.txt)

System info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.60, NixOS, 20.09.3157.95ce0f52ec1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3223.38eaa62f283"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

There was a [recent merge](https://github.com/NixOS/nixpkgs/pull/113809) which I hoped it'd fix the 20.09 at least, apparently not.
