From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: revert change to RuntimeDirectoryMode
Date: Tue, 11 Jul 2023 15:30:11 +0000
Message-ID: <242863.c1631041668@nixpkgs.nixlore.dev>
In-Reply-To: <242863@nixpkgs.nixlore.dev>
References: <242863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242863#issuecomment-1631041668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As this broke most unix socket setups and there is a far better suited `server.UNIX_SOCKET_PERMISSION` in gitea/forgejo itself.

Can we also implement that and default it to at least 660?


Also is the resolution in https://github.com/NixOS/nixpkgs/pull/208605#discussion_r1114852766 not enough? Should we write that into the changelog?
