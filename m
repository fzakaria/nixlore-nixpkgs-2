From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Wed, 13 Jul 2022 14:48:55 +0000
Message-ID: <179622.c1183321366@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1183321366
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, this should be good to go now. If we find more broken packages we can fix them after a merge.

@SuperSandro2000 Trivy is one of them and the breakage is causing me problems at work. Any chance of adding that in? See:
- https://github.com/NixOS/nixpkgs/pull/173793
- https://github.com/NixOS/nixpkgs/blob/8c6b75e3b87a91098f27158893022adaa648d299/pkgs/tools/admin/trivy/default.nix#L52-L54
