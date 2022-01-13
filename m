From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ddclient: make nsupdate protocol usuable
Date: Thu, 13 Jan 2022 20:02:19 +0000
Message-ID: <154124.c1012464404@nixpkgs.nixlore.dev>
In-Reply-To: <154124@nixpkgs.nixlore.dev>
References: <154124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154124#issuecomment-1012464404
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like my nscd fix is no longer in nixpkgs. I re-introduced it in this PR: https://github.com/NixOS/nixpkgs/pull/154928
Can you test it? It should not need `After = nscd` and this dependency should also not fix the bug you see.
