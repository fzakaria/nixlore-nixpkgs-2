From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 2.0.0 -> 2.0.6
Date: Sat, 06 Aug 2022 11:29:24 +0000
Message-ID: <182917.c1207198486@nixpkgs.nixlore.dev>
In-Reply-To: <182917@nixpkgs.nixlore.dev>
References: <182917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182917#issuecomment-1207198486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> elsewhere the policy is for PRs targeting master to go from "green to green". That means no downstream failures. Therefore, errant PRs should be reverted if they are found to cause failures.

Yes, you are right but its merged now and it would be pointless and make the git history really awkward to revert it now and then revert the revert to introduce flatbuffers_1. Next time something to look out.

> tensorflow should be ~6hrs on a 4 vCPU machine

That's really long and I can fully understand anyone that does not want to run such a long build.
Can we move the tests to passthru so that a normal build is faster and more people can run it? If it convenient then people are more likely to check it and fix it.
