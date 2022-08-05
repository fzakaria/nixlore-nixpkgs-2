From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dendrite: 0.8.9 -> 0.9.1
Date: Fri, 05 Aug 2022 21:29:24 +0000
Message-ID: <185120.c1206889850@nixpkgs.nixlore.dev>
In-Reply-To: <185120@nixpkgs.nixlore.dev>
References: <185120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185120#issuecomment-1206889850
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's currently pinned to Go 1.17, presumably due to `x/sys`. It's using a bunch of versions of it, we can try to unpin and hope for the best? (It requires Go 1.18 for generics.)
