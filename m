From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: fix local privilege escalation in pkexec
Date: Wed, 26 Jan 2022 13:13:49 +0000
Message-ID: <156750.c1022185575@nixpkgs.nixlore.dev>
In-Reply-To: <156750@nixpkgs.nixlore.dev>
References: <156750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156750#issuecomment-1022185575
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Managed to exploit the vulnerability, and this patch appears to fix it for me. On sidenote, I think adding a requirement that `argc >= 1` to `wrapper.c` could make sense, and I think I will do that in another pull request.


There is also an effort to resolve this kind of issue in the kernel.

v1 https://lore.kernel.org/lkml/20220126043947.10058-1-ariadne@dereferenced.org/T/
v2 https://lore.kernel.org/lkml/20220126114447.25776-1-ariadne@dereferenced.org/T/

via https://twitter.com/ariadneconill/status/1486199140929490949
