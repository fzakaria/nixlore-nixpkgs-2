From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.argcomplete: 2.0.0 -> 2.1.1
Date: Mon, 13 Mar 2023 15:14:01 +0000
Message-ID: <220237.c1466341776@nixpkgs.nixlore.dev>
In-Reply-To: <220237@nixpkgs.nixlore.dev>
References: <220237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220237#issuecomment-1466341776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 6 packages failed to build:
> * checkov
> * commitizen
> * datalad
> * diffoscope
> * dvc-with-remotes
> * vscode-extensions.ms-python.python

Those are all caused because my nix somehow wanted to download the sources rather than using the cache.
