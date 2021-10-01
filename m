From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: Add secrets handling
Date: Fri, 01 Oct 2021 20:39:03 +0000
Message-ID: <139466.c932536389@nixpkgs.nixlore.dev>
In-Reply-To: <139466@nixpkgs.nixlore.dev>
References: <139466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139466#issuecomment-932536389
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I originally thought about converting the configuration to an attribute set, too as @aanderse suggested, but I thought it would better fit into a separate PR.

My point is, though, that if you use an attribute set and combine that with `/etc/sssd/conf.d` files you don't need any substitutions at all - the module would work incredibly well with secrets.
