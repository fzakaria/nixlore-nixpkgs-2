From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rspamd: add sandbox
Date: Fri, 17 Jul 2020 12:03:21 +0000
Message-ID: <93293.c660070211@nixpkgs.nixlore.dev>
In-Reply-To: <93293@nixpkgs.nixlore.dev>
References: <93293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93293#issuecomment-660070211
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ProtectSystem=strict` mounts `/` as `ro`, so reading something in `/etc` should work as before.
