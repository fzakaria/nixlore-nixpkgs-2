From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains IDEA crash on start
Date: Wed, 21 Dec 2022 05:36:22 +0000
Message-ID: <206110.c1360879323@nixpkgs.nixlore.dev>
In-Reply-To: <206110@nixpkgs.nixlore.dev>
References: <206110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206110#issuecomment-1360879323
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same here.
I tested with the command below on gnome(wayland) and still have the issue.

```shell
$ _JAVA_AWT_WM_NONREPARENTING=1 NIXPKGS_ALLOW_UNFREE=1 nix run --impure "nixpkgs/nixos-22.11#jetbrains.idea-ultimate"
```
