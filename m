From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add wireguard to boot kernel modules
Date: Tue, 07 Nov 2023 07:59:54 +0000
Message-ID: <254259.c1797990903@nixpkgs.nixlore.dev>
In-Reply-To: <254259@nixpkgs.nixlore.dev>
References: <254259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254259#issuecomment-1797990903
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (less peak load). But I don't think that matters.

Yes. I would expect system boot to be a peak load situation anyhow.

The reason for the commit message was the original patch, which set kernelModules conditionally. I think the wording is fine (... *required* if security.. is true), since it explains why the change was done.
