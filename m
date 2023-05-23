From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains-toolbox: fails to start, appimage-exec.sh -w jetbrains-toolbox-extracted not such file or directory
Date: Tue, 23 May 2023 08:41:37 +0000
Message-ID: <233446.c1558818748@nixpkgs.nixlore.dev>
In-Reply-To: <233446@nixpkgs.nixlore.dev>
References: <233446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233446#issuecomment-1558818748
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep - I'm also seeing this for `rambox`. I wonder if something changed in the underlying appimage package tools.

```shell
❯ rambox
/nix/store/ykqbzmz8szcf6q7rjg0lwqxfydxf5qyq-rambox-2.1.3-init: line 19: /home/jon/nixos-config/appimage-exec.sh -w /nix/store/k313brdyw2imz2ad8xc1ygs44i8d2srs-rambox-2.1.3-extracted --: No such file or directory
```
