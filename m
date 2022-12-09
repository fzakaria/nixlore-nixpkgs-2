From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expressions using `builtins.fromTOML` + `builtins.readFile` can't be evaluated on the installer image.
Date: Fri, 09 Dec 2022 17:36:24 +0000
Message-ID: <175125.c1344579909@nixpkgs.nixlore.dev>
In-Reply-To: <175125@nixpkgs.nixlore.dev>
References: <175125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1344579909
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But we're taking this backwards: can you provide instructions to reproduce the issue (at any point in the history, even if it's fixed now)?

1. `nixos-install` from the install image is how I reproduced it, see https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1229692308
2. (Apparently) running the `os-prober` NixOS test also suffices
