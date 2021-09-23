From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] elfutils: 0.182 -> 0.185, cleanup
Date: Thu, 23 Sep 2021 18:01:45 +0000
Message-ID: <135851.c926035535@nixpkgs.nixlore.dev>
In-Reply-To: <135851@nixpkgs.nixlore.dev>
References: <135851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135851#issuecomment-926035535
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased with no new changes yet.

Need to take a look at some more cleanups @trofi found independently:

* tests + installtests can now be run (requires shebang patching for tests/*.sh)
* zstd support can be enabled
* `format` hardening can be reenabled

Sound right?
