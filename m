From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.49.0 -> 1.51.0
Date: Sat, 21 Jan 2023 18:07:11 +0000
Message-ID: <205395.c1399302219@nixpkgs.nixlore.dev>
In-Reply-To: <205395@nixpkgs.nixlore.dev>
References: <205395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205395#issuecomment-1399302219
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pop_var_context` line is irrelevant here.  That's apparently a regression in bash which is probably harmless except for adding that confusing line.
