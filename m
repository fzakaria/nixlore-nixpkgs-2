From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulsar: binary not found
Date: Tue, 11 Apr 2023 15:31:27 +0000
Message-ID: <225755.c1503620612@nixpkgs.nixlore.dev>
In-Reply-To: <225755@nixpkgs.nixlore.dev>
References: <225755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225755#issuecomment-1503620612
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try `nix run github:nixos/nixpkgs/unstable#pulsar` ?

Same issue since the command uses unstable by default i think.

```
[davidak@gaming:~]$ nix run github:nixos/nixpkgs/nixos-unstable#pulsar
error: unable to execute '/nix/store/apvf9nj79kvvh6j23qzlawxhzlxwjhc2-Pulsar-1.103.0/bin/Pulsar': No such file or directory
```
