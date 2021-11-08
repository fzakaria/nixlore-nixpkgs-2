From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proj.x86_64-darwin build failing
Date: Mon, 08 Nov 2021 19:10:04 +0000
Message-ID: <142875.c963485938@nixpkgs.nixlore.dev>
In-Reply-To: <142875@nixpkgs.nixlore.dev>
References: <142875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142875#issuecomment-963485938
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we agreed in chat that we should disable these specific tests on darwin because none of us can reproduce this failure outside hydra, so I'm going to prepare a PR to do that **but** I think we need to keep this issue open until that has gone through and we can check that hydra's output is identical to our own builds. Otherwise we could be missing the fact that it's a genuinely broken output that's being built on hydra rather than just a dodgy test going wrong on hydra.
