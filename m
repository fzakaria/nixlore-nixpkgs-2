From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Fri, 10 Nov 2023 14:02:11 +0000
Message-ID: <256230.c1805782964@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1805782964
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we could also try exposing them inside VMs inside Nix sandboxes using PCI passthrough

As this comes up from time to time, PCI passthrough is tempting and would make lots of things possible. But GPU passthrough requires careful setup of hardware, bios and software and does not reliably work (on various hardware), so I think this is not a feasible way for tests.

If it gets more usable in the future, it surely is worth exploration, but currently we are far away from that.
