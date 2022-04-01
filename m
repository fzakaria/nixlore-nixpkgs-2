From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 99.0.4844.84 -> 100.0.4896.60
Date: Fri, 01 Apr 2022 19:10:28 +0000
Message-ID: <166809.c1086240000@nixpkgs.nixlore.dev>
In-Reply-To: <166809@nixpkgs.nixlore.dev>
References: <166809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166809#issuecomment-1086240000
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos  Yeah, that's what I typically do, i.e. start the build process and then bail out at some point knowing that the chromium builds are quite the ordeal. I have to admit that I do not pay attention if I abort the build before or after the configurePhase. You are right though, it does make sense to check at least that and I'll make sure to do that in the future, most likely in an automated way so that I don't forget :) I also check Hydra after the merge because as soon as there's a successful build on master I cherry-pick it for security reasons. I didn't notice much trouble with the builds though, the failing ones are usually due to someone canceling it. Having said that, I'll be happy to join this package's maintainer list.
