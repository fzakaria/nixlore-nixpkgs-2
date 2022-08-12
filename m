From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistune_0_8: mark `knownVulnerabilities` for CVE-2022-34749
Date: Fri, 12 Aug 2022 11:57:42 +0000
Message-ID: <184209.c1213035284@nixpkgs.nixlore.dev>
In-Reply-To: <184209@nixpkgs.nixlore.dev>
References: <184209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184209#issuecomment-1213035284
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue.  Some of our channel-critical tests depend on mistune (transitively?), so we're stuck without evaluations: https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors
