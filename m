From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoconf: missing runtime dependency on /bin/sed, /bin/expr, basename,...
Date: Sat, 11 Sep 2021 09:29:51 +0000
Message-ID: <137360.c917375323@nixpkgs.nixlore.dev>
In-Reply-To: <137360@nixpkgs.nixlore.dev>
References: <137360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137360#issuecomment-917375323
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since autoconf should always be used in nix-shell, so with what stdenv provides in the $PATH, we could eschew potential bootstrapping issues by replacing `/bin/sed` by `sed` etc.
