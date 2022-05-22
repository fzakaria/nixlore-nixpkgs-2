From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sun, 22 May 2022 14:08:25 +0000
Message-ID: <120479.c1133903815@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1133903815
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> alrighty! I've done everything you asked for.

Perfect!

> If you don't mind @IvarWithoutBones, i have one question for future PRs about practices i am not sure about

Of course, I never mind any questions :blush:

> if a reviewer asks for a bigger number of changes like you did, is it best practice to make isolated commits for every requested change and keep them unsquashed i.e. visible until you have time to approve them one by one, or is it okay like i did and squash the review-changes to the final set of commits?

I personally prefer the way you did here, by just squashing the commits to be in the final state they should be. As a reviewer I'd look over all the code again anyways, so if any feedback was wrongfully adressed I can just comment on it based on that. This should make the the process of reviewing a bit more streamlined since we can just merge the PR if it looks good, and won't have to wait on a rebase.

>  is it okay or super annoying if i reply to every single change-comment?

I personally do not mind that, although I can see it being a bit annoying if theres a lot of suggestions. I always try to just reply to comments if they're questions, or if I have something to add to it. If every comment would just be "fixed this" I'd recommand to leave a thumbs up emoji and post one comment on the PR itself saying you've adressed all the feedback, so that the reviewer does get a notification for it.
