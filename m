From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Wed, 23 Mar 2022 20:07:24 +0000
Message-ID: <147272.c1076771425@nixpkgs.nixlore.dev>
In-Reply-To: <147272@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#issuecomment-1076771425
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Profpatsch mostly to avoid logging the build log, which is excessive duplication and not something that can be relied on either, as logs of cached builds won't be duplicated into the system log anyway.

Ah you mean the nix output is already accessible with `nix log` … but then we should at least print & log the paths as well.
