From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: fix platform check
Date: Mon, 23 Oct 2023 20:28:01 +0000
Message-ID: <260068.c1775968077@nixpkgs.nixlore.dev>
In-Reply-To: <260068@nixpkgs.nixlore.dev>
References: <260068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260068#issuecomment-1775968077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah.

So this PR is correct at the moment, because our rust hooks aren't spliced.

When we get the rust hooks spliced we will need to revert this, however.  But until then it's the right change.

https://github.com/NixOS/nixpkgs/issues/263019
