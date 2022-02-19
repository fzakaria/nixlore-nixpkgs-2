From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] libspf2: Switch to a more supported upstream
Date: Sat, 19 Feb 2022 20:25:18 +0000
Message-ID: <160927.c1046096986@nixpkgs.nixlore.dev>
In-Reply-To: <160927@nixpkgs.nixlore.dev>
References: <160927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160927#issuecomment-1046096986
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👍 

> I tried to contact the author to clarify this but did not receive any reply so far: https://discourse.nixos.org/t/replacing-a-package-with-my-own-fork/15668/5

Thanks for pointing me to this previous discussion. It clarifies the `libspf2` situation for me.

The different versioning _could_ be an issue if we ever want to come back to the original repo later down the road (nix will see a downgrade). But I guess this scenario is unlikely given that upstream is unresponsive.
