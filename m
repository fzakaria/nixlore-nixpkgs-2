From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Fri, 09 Apr 2021 17:33:08 +0000
Message-ID: <118661.c816841030@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-816841030
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not a fan of future-proofing by imposing requirements that might materialize one day. It increases the scope of work to be done. Maybe we'll stick with GitHub for another 10 years and then use something completely different, so a vendor-free solution is also useless at that point. Who knows?

Yeah I have no idea about the current state of the discussion, so let's leave that out here :+1:  

> I 100% agree with nitpicking being the demotivator, but I'd like to keep that discussion as part of documenting the contributing guidelines, not here to prevent catch-all.

Works for me. Wasn't sure if I'm the only one, so I thought it makes sense to mention it here (or in other words: I'm personally not 100% convinced at the moment that reviews bring an actual benefit in *every* case).

>Even though I mentioned that this conflicts with e.g. Domen's suggestion, I'm not sure I agree here:
>
> When PRs are supposed to be backported, we have a needs: port to stable-label. Or in other words: (at least) I usually bring this topic up when a PR is open. So finding out whether it's fine to backport is already part of the "main" PR and that's why I actually consider a backport (i.e. a push to a release branch) part of the merge process.
>
> Of course this doesn't apply to patches that are e.g. pretty huge or have non-trivial conflicts after a cherry-pick. Then a PR is obviously necessary.

Any comment on this? :) Because this may be relevant for the policy itself :)
