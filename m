From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [20.09] Switch latest kernel to 5.10
Date: Sun, 10 Jan 2021 11:39:55 +0000
Message-ID: <108609.r564855240@nixpkgs.nixlore.dev>
In-Reply-To: <108609@nixpkgs.nixlore.dev>
References: <108609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108609#pullrequestreview-564855240
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

20.09's ZFSs are not compatible with 5.10.

We should at least backport https://github.com/NixOS/nixpkgs/pull/108646 to zfsUnstable before we bump _latest.
