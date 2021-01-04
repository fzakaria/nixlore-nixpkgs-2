From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use gcc9 for aarch64
Date: Mon, 04 Jan 2021 11:47:26 +0000
Message-ID: <108200.c753930552@nixpkgs.nixlore.dev>
In-Reply-To: <108200@nixpkgs.nixlore.dev>
References: <108200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108200#issuecomment-753930552
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using a different gcc for different architectures is a bad idea, guaranteed to cause lots of confusion. Maybe we should just stick to GCC 9 for now.
