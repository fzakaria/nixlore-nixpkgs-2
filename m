From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code
Date: Sat, 08 Jul 2023 12:44:14 +0000
Message-ID: <232963.c1627234215@nixpkgs.nixlore.dev>
In-Reply-To: <232963@nixpkgs.nixlore.dev>
References: <232963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232963#issuecomment-1627234215
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would those be merged quicker? It's not like a PR to do that will do any good unless it's merged much quicker.

It's more of "for whatever reason, if we have to delay upgrades, we can inform our users in a timely fashion and honestly"
Obviously, we want fast security updates, but distribution work is to do the rigorous work and triage everything.

My position is that:

- knownVuln is cheap
- merging the fix / backporting the patch / testing everything can be expensive and knownVuln can also bring you help because k3s users will see the problem, come into the issues / PRs, help to triage/test/fix and then you get faster merges IMHO.

But that's a 2 cents position. You are the maintainers, I trust your judgement.

> (edit: also, thank you @RaitoBezarius, very much appreciate the help and references and talking through this! I don't want to sound un-grateful for your help here!)

No worries, thank *YOU* for bearing it with me, I know it's not a super easy position to be in, so thank you for sticking around. I appreciate it.
