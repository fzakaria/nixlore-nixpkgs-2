From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build -A pkgsMusl.coreutils fails (syntax error in configure)
Date: Thu, 07 Jan 2021 12:19:41 +0000
Message-ID: <108661.c756083168@nixpkgs.nixlore.dev>
In-Reply-To: <108661@nixpkgs.nixlore.dev>
References: <108661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108661#issuecomment-756083168
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git bisect points to 3f42dfe7d9b0e2cc1485cede6e82b59b09d60838 (autoconf: 2.69 -> 2.70) by @alyssais as the offending commit.
