From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanidm: 1.1.0-alpha.9 -> 1.1.0-alpha.10
Date: Tue, 06 Dec 2022 22:50:41 +0000
Message-ID: <200354.c1340116964@nixpkgs.nixlore.dev>
In-Reply-To: <200354@nixpkgs.nixlore.dev>
References: <200354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200354#issuecomment-1340116964
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit unfortunate that people now need to configure `BindPaths` for the ACME path. That is pretty much not discoverable unless you know what kind of hardening options exist or have been set.

Maybe we should mount `/var/lib/acme` by default? Or the basedir of the `tls_chain` and `tls_key` path.
