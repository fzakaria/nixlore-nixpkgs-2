From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Fri, 05 Sep 2025 11:46:34 +0000
Message-ID: <132206.c3258066295@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-3258066295
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @wetisobe, thanks a lot for the feedback! I ran into the same issue on my Mechrevo 14X (it uses the same board as the InfinityBook 14 Gen9). Looks like the `tuxedo-drivers` package in `nixpkgs` repo might be missing some patches, which is probably why it doesn’t behave correctly on NixOS.
