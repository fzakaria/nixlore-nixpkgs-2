From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] common-updater-scripts: Support flake-compat repos
Date: Sat, 24 Apr 2021 11:49:29 +0000
Message-ID: <120488.r644025906@nixpkgs.nixlore.dev>
In-Reply-To: <120488@nixpkgs.nixlore.dev>
References: <120488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120488#pullrequestreview-644025906
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Although I am not using flake, the diff looks good to me.
Verified that updating xfce, lxqt and mate still works with the commands:
``` console
$ nix-shell maintainers/scripts/update.nix --argstr path xfce
$ nix-shell maintainers/scripts/update.nix --argstr path lxqt
$ nix-shell maintainers/scripts/update.nix --argstr path mate
```

Reviewed-by: romildo <romildo@users.noreply.github.com>
