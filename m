From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rspamd: add sandbox
Date: Sat, 18 Jul 2020 06:19:43 +0000
Message-ID: <93293.c660435528@nixpkgs.nixlore.dev>
In-Reply-To: <93293@nixpkgs.nixlore.dev>
References: <93293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93293#issuecomment-660435528
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding testing, I suggest to add those hardening options to https://github.com/rspamd/rspamd/blob/master/rspamd.service as well and let the rspamd maintainers have a look at it in a pr. We don't need to wait from them to merge it, but they usually have better ideas about the internals. We did something similar for netdata: https://github.com/netdata/netdata/pull/9234
If they merge it we can take it from there and they hopefully update & maintain it according to the privileges rspamd needs.
