From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.getExe: Do not make assumptions about the main program"
Date: Fri, 04 Aug 2023 14:13:46 +0000
Message-ID: <247120.c1665677954@nixpkgs.nixlore.dev>
In-Reply-To: <247120@nixpkgs.nixlore.dev>
References: <247120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247120#issuecomment-1665677954
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PRs to add `meta.mainProgram` to many packages have already been merged, they will hit the unstable channel soon.

The whole idea of the warning (and maybe at some point error) is to have people add `meta.mainProgram` immediately in the future. So I don't really see the point of this PR.
