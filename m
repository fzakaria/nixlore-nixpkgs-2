From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texdoc: install zsh completion
Date: Sat, 05 Aug 2023 12:57:21 +0000
Message-ID: <247323.c1666498999@nixpkgs.nixlore.dev>
In-Reply-To: <247323@nixpkgs.nixlore.dev>
References: <247323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247323#issuecomment-1666498999
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would consider using the `installShellCompletion` function supplied by `installShellFiles`. That would ensure that the location ends up correct.
I'm not sure how that would tie in correctly with your current procedure, but it seems this would be applicable:
https://github.com/NixOS/nixpkgs/blob/404abaa27acc261d654bd8ec384641200feb8e2a/pkgs/build-support/setup-hooks/install-shell-files.sh#L76
