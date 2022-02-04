From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-21.11] vengi-tools: 0.0.14 -> 0.0.17 and related changes
Date: Fri, 04 Feb 2022 12:09:10 +0000
Message-ID: <158094.c1029930182@nixpkgs.nixlore.dev>
In-Reply-To: <158094@nixpkgs.nixlore.dev>
References: <158094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158094#issuecomment-1029930182
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failure is unrelated. Apparently cmake was not updated on this branch, so the "unpin cmake" commit has to be removed. I guess I can't write to this branch, so I'll open another pr
