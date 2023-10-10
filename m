From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Tue, 10 Oct 2023 19:34:18 +0000
Message-ID: <197607.c1756102375@nixpkgs.nixlore.dev>
In-Reply-To: <197607@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#issuecomment-1756102375
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the `OSBCSYSINI` environment variable had mixed results when we tried it. It worked on some machines but not others.

[We ended up building the path into the executable.](https://github.com/hasura/graphql-engine/blob/76604c6f231fec55d46c55f5dc60f3bca4987547/nix/shell.nix#L20-L36)
