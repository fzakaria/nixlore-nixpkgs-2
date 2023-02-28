From: "apathyspace" <apathyspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: update addressbook subscriptions
Date: Tue, 28 Feb 2023 04:03:19 +0000
Message-ID: <167109.c1447542349@nixpkgs.nixlore.dev>
In-Reply-To: <167109@nixpkgs.nixlore.dev>
References: <167109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167109#issuecomment-1447542349
X-GitHub-Login: apathyspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@curbengh I don't remember exactly, but there were some inconsistency at the time. I think  inr.i2p didn't carry reg.i2p address or something like that. It all resulted in being unable to resolve torproject.i2p, that's basically the whole reason why I opened this PR. 

As for the upstream reason, I wouldn't know, maybe it was the above, maybe having fewer domains in the root node is actually beneficial, with faster loading, or something like that.
