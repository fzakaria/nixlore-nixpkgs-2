From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: broaden explicit libc++abi linking for LLVM stdenv
Date: Tue, 19 Jul 2022 09:25:11 +0000
Message-ID: <181485.r1043112058@nixpkgs.nixlore.dev>
In-Reply-To: <181485@nixpkgs.nixlore.dev>
References: <181485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181485#pullrequestreview-1043112058
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm the linking errors are fixed when always including libc++abi. I am still curious why it was guarded by `isLinux` in the first place though?

Reviewed-by: toonn <toonn@users.noreply.github.com>
