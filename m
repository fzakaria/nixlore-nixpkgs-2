From: "simensen" <simensen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: 0.16.0 -> 0.16.4
Date: Wed, 08 Feb 2023 14:46:32 +0000
Message-ID: <215142.c1422711900@nixpkgs.nixlore.dev>
In-Reply-To: <215142@nixpkgs.nixlore.dev>
References: <215142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215142#issuecomment-1422711900
X-GitHub-Login: simensen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to make sure this discussion regarding `launchd` doesn't hinder the approval of this PR. :) If it would be better for me to start another discussion somewhere else regarding the daemon's inability to locate the docker command, I'm happy to do so.

-----

That said, what I notice about the `mutagen.nix` is that it doesn't do anything *at all* with `launchd` registration on its own. It occurs to me that this probably means we'd either need to have mutagen's nix configuration (optionally|always) configure `launchd` or ignore it entirely. This seems like it would be best to maybe continue this conversation in a new discussion or issue on Mutagen's repo and/or in slack. I'm "@Beau Simensen" in Mutagen slack if you would like to reach out to me there. :)
