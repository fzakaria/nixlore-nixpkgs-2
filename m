From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling aarch64-multiplatform elm package returns Error "attribute 'runtimeShell' missing"
Date: Thu, 25 Aug 2022 16:12:24 +0000
Message-ID: <188296.c1227481863@nixpkgs.nixlore.dev>
In-Reply-To: <188296@nixpkgs.nixlore.dev>
References: <188296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188296#issuecomment-1227481863
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from log this error doesn't really seems to be elm specific as you correctly point out. Anyway I think having this working might be worth change avoiding the issue. @ParetoOptimalDev will you be able submit PR for this? I don't have a way to reproduce this which I think will be critical for being effective to address that. Maybe the changes required would be really minimal https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/elm/default.nix#L21
