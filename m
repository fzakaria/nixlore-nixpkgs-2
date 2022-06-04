From: "artemislena" <artemislena@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nitter is outdated
Date: Sat, 04 Jun 2022 19:38:13 +0000
Message-ID: <176216.c1146674719@nixpkgs.nixlore.dev>
In-Reply-To: <176216@nixpkgs.nixlore.dev>
References: <176216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176216#issuecomment-1146674719
X-GitHub-Login: artemislena
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Make a PR.

fc17: Sorry… if we knew how… we would already… I mean… we know how to do a PR… but not the entire dependencies thing and how to get the SHA256 hash and how to test it… We… haven't ever done any Nix packaging…

> Please note that Nitter is a rolling-release software, there is no "stable" versions so it is quite hard to know when to update.

L: Yeah, we saw that, hence why we just set the "version" to the date of the latest commit, which is apparently what you did previously too. Maybe updating (automatically) on new commits would make sense? It looks like the Docker image does that, I think. We'd honestly even use that (even though that means we would have to use an amd64 machine, unless we want to use a third-party image), but then we either couldn't make our config public, or would miss out on having a secret HMAC key, because apparently you can't set things through environment variables or a second config file or the like, as far as we can tell.

> if you believe that the new version brings interesting changes or fixes

T.: Dunno. I mean, the video format thingy's *a* change, n the other stuff seems sensible too (I mean, updating dependencies's always good, given there might be security issues in old versions n what not).
