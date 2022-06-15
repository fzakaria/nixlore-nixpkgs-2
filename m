From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: add pkgs.pulseaudio to pipewire-pulse user unit path
Date: Wed, 15 Jun 2022 08:13:14 +0000
Message-ID: <173160.r1007056476@nixpkgs.nixlore.dev>
In-Reply-To: <173160@nixpkgs.nixlore.dev>
References: <173160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173160#pullrequestreview-1007056476
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

FWIW, the error in question is
```
Jun 14 17:16:39 <hostname> pipewire-pulse[9091]: pw.conf: execvp error 'pactl': No such file or directory
```
caused by
https://github.com/NixOS/nixpkgs/blob/69443b19b8aa329b7f415e2ed6254c1c916254f3/nixos/modules/services/desktops/pipewire/daemon/pipewire-pulse.conf.json#L37

Reviewed-by: klemensn <klemensn@users.noreply.github.com>
