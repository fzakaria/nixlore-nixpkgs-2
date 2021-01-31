From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: 8.13+beta1 -> 8.13.0
Date: Sun, 31 Jan 2021 20:41:47 +0000
Message-ID: <109479.c770447265@nixpkgs.nixlore.dev>
In-Reply-To: <109479@nixpkgs.nixlore.dev>
References: <109479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109479#issuecomment-770447265
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now I'm wondering, why did my previous hash work?

When there is already a path in the store with the expected hash, nix is lazy and won’t try to build it again.
