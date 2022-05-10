From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: fix sha256 for x86_64-linux/aarch64-linux
Date: Tue, 10 May 2022 09:59:33 +0000
Message-ID: <172284.c1122182233@nixpkgs.nixlore.dev>
In-Reply-To: <172284@nixpkgs.nixlore.dev>
References: <172284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172284#issuecomment-1122182233
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grr, this built with the old hashes on ofborg yesterday...

Yeah, in general this mechanism isn't fantastic - hashes are likely to change and it can be difficult to test. Wrapping the entire fetch phase in one fixed output derivation is problematic.

I'll look at the aarch64 hash when I get home today
