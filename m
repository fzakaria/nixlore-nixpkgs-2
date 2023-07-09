From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-cachalot: init at 2.5.3
Date: Sun, 09 Jul 2023 11:23:59 +0000
Message-ID: <241299.c1627686914@nixpkgs.nixlore.dev>
In-Reply-To: <241299@nixpkgs.nixlore.dev>
References: <241299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241299#issuecomment-1627686914
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> | Moving forwards towards what? This PR has no user, no usecase except easing the upstream of Baserow and dealing with such things is clearly not going to make the upstream faster. this is a python package. Maybe the OP needed this package for someone else he wanted to contribute. Any package made available to everyone is a win IMO. it reduces the chance that people come to nixpkgs and leave because stuff is just not ready.

This is… literally written in the description of the initial PR. Making this package available to everyone is not necessarily a win, this makes large scale upgrades harder with no real win.

> | For example, here's OP have been asked to pick up and finish the work #238407 which was asked long time ago and was ignored. It has been 3 weeks, what do we do about this? Something not finish is not ideal, I can't disagree on that. But isn't it better to have something working than nothing at all ? I understand your frustration with having sub-par code, but on the other side is the frustration of the end user with having things that are missing. I don't think there is a perfect situation here, we have to balance speed with code cleanliness.

Ah yes, legal compliance risk is "better than having nothing at all", is that right? I think you are sorely missing the point, it's not even about speed or code cleanliness, which are two dimensions I don't even agree on.

> 
> | I will repeat it again. Formal approval is necessary in almost all the cases. The frustration concern and "slowness" concern are all orthogonal, collaborating with so many people cannot happen at the speed of light, it has to have rules and let time do its things. I don't think this is practical in the current state of things. There aren't enough people to review everything. You could end up waiting for months before having someone review. This is just not a good contributor experience. People end up not contributing because of not being able to find someone for review. What I suggest is
> 
> * Open a PR and wait for a reasonable amount of time. If no one comes to review then just merge it.
> * If someone has come then try to get their approval. If there isn't a response within a particular timeframe then merge.
>   The cases of people coming and never having time to circle back are too many. I don't think the case of people self merging is a minority at this point. If you are working on something no one is interested then it's a necessary.
>   Unless we define a better rule than the strict ideal, I don't think we can have everyone on board.
> 
> People loosing motivation because things don't move forward is a very real concern, and It's my opinion that we can't ignore this.

OK, do you have a source to prove this? Is there people out there not contributing to nixpkgs due to that? How did you collect this information? Stop pushing claims like those without a shrewd of evidence.

We **do** have sources on valuable contributors who are **quitting** nixpkgs because a lot of people in here think that their right to have their change "fast" in nixpkgs is more important than anything else.

If anything else, we should not ignore this much more.

> I would love a future where you can't merge without an approval and you get a review in 24h, I very much believe we can create this.

Pardon the brutality, I think this is disillusion, you are underestimating the amount of efforts to make such a large project works and it shows. Time is not that compressible, and having SLO on review times is mind-boggling.

---

Anyway, I lost enough time on that matter, I am not interested into debating further.
