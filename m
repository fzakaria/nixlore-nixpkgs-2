From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/containers: move to settings model for containersConf
Date: Tue, 06 Apr 2021 20:37:14 +0000
Message-ID: <118409.c814422627@nixpkgs.nixlore.dev>
In-Reply-To: <118409@nixpkgs.nixlore.dev>
References: <118409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118409#issuecomment-814422627
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure what the problem is here. It looks like there's some sort of conflict between option prefixes:
```
error: The option `virtualisation.containers.containersConf' in `/home/runner/work/nixpkgs/nixpkgs/nixos/modules/virtualisation/containers.nix' is a prefix of options in `/home/runner/work/nixpkgs/nixpkgs/nixos/modules/virtualisation/containers.nix'.
(use '--show-trace' to show detailed location information)
Error: Process completed with exit code 1.
```
