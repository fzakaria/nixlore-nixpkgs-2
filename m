From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: reduce closure size
Date: Sat, 02 Oct 2021 14:05:54 +0000
Message-ID: <140276.c932757710@nixpkgs.nixlore.dev>
In-Reply-To: <140276@nixpkgs.nixlore.dev>
References: <140276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140276#issuecomment-932757710
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

babashka provides a static binary (no linked libraries), which works with nixOS, it's only ~80 Mb.
Not sure if it's a good idea, but maybe we could try to do the same with nix. That could lead to small babashka docker images built with nix (also, not sure about it, but it would be nice to investigate it)

I don't have time to test this PR now, but if nothing breaks, makes sense to merge it for now, the size reduction is huge. We can have another PR to refine it
