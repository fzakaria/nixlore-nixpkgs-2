From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcachefs-tools: add symlink for mount.bcachefs and fix runtime deps
Date: Sun, 01 Jan 2023 19:12:12 +0000
Message-ID: <208257.c1368513074@nixpkgs.nixlore.dev>
In-Reply-To: <208257@nixpkgs.nixlore.dev>
References: <208257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208257#issuecomment-1368513074
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that encrypted bcachefs partitions were broken in nixpkgs master with the current kernel release. I fixed it by bumping to the latest commit of bcachefs and switching to linux 6.1.
