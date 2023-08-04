From: "jsirois" <jsirois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.pex vendoring fails
Date: Fri, 04 Aug 2023 03:47:23 +0000
Message-ID: <246448.c1664929721@nixpkgs.nixlore.dev>
In-Reply-To: <246448@nixpkgs.nixlore.dev>
References: <246448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246448#issuecomment-1664929721
X-GitHub-Login: jsirois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, great.

> Sandboxed builds do not work inside Docker as we can't create required namespaces from an unprivileged container.

I used `--privileged` in addition to mounting in that custom nix config.
