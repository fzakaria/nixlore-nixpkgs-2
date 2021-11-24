From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: add configDir option
Date: Wed, 24 Nov 2021 12:02:08 +0000
Message-ID: <147248.c977811907@nixpkgs.nixlore.dev>
In-Reply-To: <147248@nixpkgs.nixlore.dev>
References: <147248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147248#issuecomment-977811907
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If `netdata` service will write to this folder, then need to add parametr `serviceConfig.ReadWritePaths`.

It's read only configuration directory, the only difference is we build our own instead of using `${pkgs.netdata}/lib/netdata/conf.d`.
