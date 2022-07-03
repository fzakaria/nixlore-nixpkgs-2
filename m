From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.24.1+k3s1 -> 1.24.2+k3s1
Date: Sun, 03 Jul 2022 22:38:40 +0000
Message-ID: <179412.c1173184486@nixpkgs.nixlore.dev>
In-Reply-To: <179412@nixpkgs.nixlore.dev>
References: <179412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179412#issuecomment-1173184486
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the kinda slow response; I hope you feel better quickly @superherointj !

Looking at this PR, it looks like the hash is right. When I run the update script again locally, it doesn't give me an error (and no diff, same hash as this PR has), and `nix build '.#k3s'` on this PR builds it right.

I'm not sure where you're seeing a hash mismatch error, is it just on your machine? Maybe there was a network issue and it's the hash of a github error page or something? I guess that doesn't really make sense because `--unpack` would fail if it weren't a gzip file downloaded, so I really don't have a great explanation for how you might see that.
