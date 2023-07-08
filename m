From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-cachalot: init at 2.5.3
Date: Sat, 08 Jul 2023 17:29:40 +0000
Message-ID: <241299.c1627435390@nixpkgs.nixlore.dev>
In-Reply-To: <241299@nixpkgs.nixlore.dev>
References: <241299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241299#issuecomment-1627435390
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand your concern here, but i understand the will to try moving something forward.

Moving forwards towards what? This PR has no user, no usecase except easing the upstream of Baserow and dealing with such things is clearly not going to make the upstream faster.

> I think what happened is that there was one comment to be taken care of, he took care of it and merged.

Yes and? I wrote:

> ofborg-eval didn't even finish, no approval, force push at the last minute.

No attestation of testing, nothing, the difference with pushing to master is very small here.

> Waiting for formal approval can sometimes take a bit of time and when you can only spend a weekend on contributing, it could delay a PR by a week. The hard part about asking for an approval is that sometimes people are busy and never respond.
> Maybe we could have a process of asking for confirmation after someone commented on a PR and a minimum wait of 48h before taking any action. I know we talked about a week in a chat once, im trying to find a middle ground to not have too much frustration on the side of the contributors as well. I think we also want to make it an enjoyable process for people submitting a contribution otherwise we will always be in short numbers against an increasingly growing amount of work.
> 
> Im just trying to brainstorm here and not making any formal suggestions. My intention is not to hurt anyones feeling but to have a nice atmosphere between very valuable contributors.

I will repeat it again. Formal approval is **necessary** in _almost_ all the cases. The frustration concern and "slowness" concern are all orthogonal, collaborating with so many people cannot happen at the speed of light, it has to have rules and let time do its things.

The concern about work growing while not having enough contributors is interesting because this PR does not address any current in nixpkgs, it just creates more work for everyone and for me to stumble on this type of stuff again and again.

For example, here's OP have been asked to pick up and finish the work https://github.com/NixOS/nixpkgs/pull/238407 which was asked long time ago and was ignored. It has been 3 weeks, what do we do about this?

There are rules to make the contribution process enjoyable for **everyone** and this must not happen at the expense of others. Enough valuable contributors have been burned out by this very selfish behavior of wanting to have fast PRs merged.
