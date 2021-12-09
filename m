From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-emulators/kitty: Fix ShellCheck lints
Date: Thu, 09 Dec 2021 22:42:17 +0000
Message-ID: <148947.c990366404@nixpkgs.nixlore.dev>
In-Reply-To: <148947@nixpkgs.nixlore.dev>
References: <148947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148947#issuecomment-990366404
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would be better as a hook
https://nixos.org/manual/nixpkgs/stable/#ssec-setup-hooks

Agreed.

`shellcheck` also needs to be pinned somehow (and consistently treewide, not per package), see https://github.com/NixOS/nixpkgs/pull/148845 where the package broke after we bumped `shellcheck`.
