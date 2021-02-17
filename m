From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: install systemd files
Date: Wed, 17 Feb 2021 06:03:52 +0000
Message-ID: <113045.c780323925@nixpkgs.nixlore.dev>
In-Reply-To: <113045@nixpkgs.nixlore.dev>
References: <113045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113045#issuecomment-780323925
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should patch the `ExecStart` bit as it currently refers to `/usr/bin/podman`.
