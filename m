From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: 0.15 -> 0.16
Date: Sat, 21 Aug 2021 05:14:06 +0000
Message-ID: <134964.c903060456@nixpkgs.nixlore.dev>
In-Reply-To: <134964@nixpkgs.nixlore.dev>
References: <134964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134964#issuecomment-903060456
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134964` at 07a2c210 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- astroid

  1 suggestion:

- warning: unused-argument

Unused argument: `vim_configurable`.
Near pkgs/applications/networking/mailreaders/astroid/default.nix:2:70:
```
  |
2 | , libsass, notmuch, boost, wrapGAppsHook, glib-networking, protobuf, vim_configurable
  |                                                                      ^
```
--------

Result of `nixpkgs-review pr 134964` at 07a2c210 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- astroid
